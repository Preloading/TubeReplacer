// parsing.x
// TubeReplacer
//
// Data format detection and routing (XML vs JSON)
// Also handles subscription caching for POST requests

#include <Foundation/Foundation.h>
#include "appheaders.h"
#include "Translators/TRTranslators.h"
#include "general.h"

#pragma mark - Format Detection & Parsing

%hook YTTBParser

-(id)parse:(NSData*)rawData error:(NSError **)error {
    if (!rawData || [rawData length] == 0) {
        NSLog(@"TubeReplacer: Empty data received");
        return nil;
    }

    // NSLog(@"rawData -> %@", rawData);
    
    const unsigned char* bytes = [rawData bytes];
    NSUInteger length = [rawData length];
    NSData *cleanData = rawData;

    NSDictionary *preferences = [NSDictionary dictionaryWithContentsOfFile:@"/var/mobile/Library/Preferences/dev.preloading.tubereplacer.preferences.plist"];
    if (preferences[@"DebugNetworkRequests"]) {
        NSString *path = @"/var/mobile/Library/Preferences/tubereplacer_network_log.txt";
        NSFileManager *fileManager = [NSFileManager defaultManager];

        if (![fileManager fileExistsAtPath:path]) {
            [fileManager createFileAtPath:path contents:nil attributes:nil];
        }
        NSMutableData *dataToWrite = [NSMutableData data];
        [dataToWrite appendData:[@"========Tub3R3p1@c3r_Un1qu3-S3p3r@t0r_!&479(21!#9hfa@a1===============" dataUsingEncoding:NSUTF8StringEncoding]];
        [dataToWrite appendData:rawData];

        NSFileHandle *fileHandle = [NSFileHandle fileHandleForWritingAtPath:path];
        [fileHandle seekToEndOfFile];
        [fileHandle writeData:dataToWrite];
        [fileHandle closeFile];
    }
    
    // Strip Google's anti-XSS prefix: )]}'\\n
    // This is prepended to JSON responses to prevent JSONP hijacking
    if (length >= 5 && 
        bytes[0] == ')' && 
        bytes[1] == ']' && 
        bytes[2] == '}' && 
        bytes[3] == '\'' && 
        bytes[4] == '\n') {
        bytes += 5;
        length -= 5;
        cleanData = [NSData dataWithBytes:bytes length:length];
    }
    
    // Detect format by first character
    if (length > 0 && bytes[0] == '<') {
        // XML format - use legacy TBXML parser
        NSLog(@"TubeReplacer: XML detected, using TBXML");
        TBXML *xml = [%c(TBXML) tbxmlWithXMLData:cleanData error:error];
        if ([xml rootXMLElement]) {
            YTTBXMLElement *rootElement = [[[%c(YTTBXMLElement) alloc] 
                initWithElement:[xml rootXMLElement]] autorelease];
            return [self parseElement:rootElement error:error];
        }
        return nil;
    } 
    else if (length > 0 && bytes[0] == '{') {
        // JSON format - parse and route to translators
        NSLog(@"TubeReplacer: JSON detected");
        id json = [NSJSONSerialization 
            JSONObjectWithData:cleanData 
            options:NSJSONReadingMutableContainers 
            error:error];
        
        if (!json) {
            NSLog(@"TubeReplacer: JSON parsing failed");
            return nil;
        }
        
        // Route to parseElement which will use the appropriate translator
        return [self parseElement:json error:error];
    } 
    else {
        NSLog(@"TubeReplacer: Unknown format, first byte: 0x%02X", bytes[0]);
        return nil;
    }
}

%end

#pragma mark - POST Request Caching

%hook YTGDataService

- (void)makePOSTRequest:(YTGDataRequest *)request
             withParser:(id)parser
          responseBlock:(id)responseBlock
             errorBlock:(id)errorBlock {
    
    // Wrap the response block to intercept certain responses for caching
    void (^originalResponseBlock)(id) = [responseBlock copy];

    void (^wrappedResponseBlock)(id) = ^(id response) {
        // Cache subscriptions when fetching subscription page
        NSLog(@"parser -> %@", parser);
        if (parser == [self valueForKey:l(@"subscriptionPageParser")]) {
            id cache = [self valueForKey:l(@"subscriptionCache")];
            [cache setValue:@100000 forKey:l(@"countLimit")];
            [self cacheSubscriptionsFromSubscriptionPage:response];
        }

        if (parser == [self valueForKey:l(@"channelParser")]) {
            id cache = [self channelCache];
            [cache setValue:@100000 forKey:l(@"countLimit")];
            [self cacheChannel:response];
        }

        

        if (parser == [self valueForKey:l(@"channelPageParser")]) {
            id cache = [self channelCache];
            for (id channel in [response entries]) {
                [cache setValue:@100000 forKey:l(@"countLimit")];
                [self cacheChannel:channel];
            }
            
        }

        if (originalResponseBlock) {
            originalResponseBlock(response);
        }
    };

    %orig(request, parser, wrappedResponseBlock, errorBlock);
    
    [originalResponseBlock release];
}

// rewritten to allow the setting of the UA
-(void)makeCustomRequest:(YTGDataRequest*)gdataRequest 
                        method:(NSString*)httpMethod 
                        parser:(id)parser 
                        responseBlock:(id)responseBlock 
                        errorBlock:(void(^)(NSError *error))errorBlock
{
    [gdataRequest retain];
    [httpMethod retain];
    [parser retain];
    [responseBlock retain];
    [errorBlock retain];
    
    GTMOAuth2Authentication *authentication = [gdataRequest authentication];

    if (authentication == nil) {
        // is "YTUserAuth", but that doesn't exist? This function decompiled SO poorly
        authentication = [[self valueForKey:l(@"userAuth")] authentication];
    }

    YTGDataRequest *newGDataRequest;
    if ([version() isEqualToString:@"1.0.0"] || [version() isEqualToString:@"1.0.1"] || [version() isEqualToString:@"1.1.0"]) {
        newGDataRequest = gdataRequest;
    } else {
        newGDataRequest = [self addDelegatedChannelIDToRequest:gdataRequest withAuth:authentication];
    }
    // [gdataRequest release];

    NSURL *url = [newGDataRequest URL];
    NSMutableURLRequest *request = [NSURLRequest defaultMutableRequestWithURL:url];
    // [url release];

    // [request addValue:@"2.1" forHTTPHeaderField:@"GData-Version"];
    [request setHTTPMethod:httpMethod];
    // [httpMethod release];
    [request setHTTPBody:[newGDataRequest body]];
    [request addValue:@"application/json; charset=utf-8" forHTTPHeaderField:@"Content-Type"];
    // [request addValue:@"application/atom+xml; charset=utf-8" forHTTPHeaderField:@"Content-Type"];

    // Useragent smuggling
    NSString *userAgent = objc_getAssociatedObject(gdataRequest, "_userAgent");
    if (userAgent != nil) {
        [request addValue:userAgent forHTTPHeaderField:@"OV-User-Agent"];
        // [userAgent release];
    }

    [(YTDeviceAuthorizer*)[self valueForKey:l(@"deviceAuthorizer")] signURLRequest:request completionBlock:^(NSError *error) {
        // w h a t
        if (error != nil) {
            errorBlock(nil);
        } else {
            [self performHTTPRequest:request withAuthorizer:authentication parser:parser responseBlock:responseBlock errorBlock:^(NSError *error){
                // 1.3.0, sub_2BCCC, this confuses me
                if ([version() isEqualToString:@"1.0.0"] || 
                    [version() isEqualToString:@"1.0.1"] || 
                    [version() isEqualToString:@"1.1.0"] ||
                    [version() isEqualToString:@"1.2.1"] || 
                    [version() isEqualToString:@"1.3.0"] || 
                    [version() isEqualToString:@"1.4.0"]
                ) {
                    errorBlock([self parseError:error]);
                } else {
                    errorBlock(error);
                }
            }];
        }
    }];

    [parser release];
    [responseBlock release];
    [errorBlock release];
    
}

// are you starting to get the feeling 1.0.1 was rushed and they did a massive cleanup from 1.1.0
-(void)makeWriteRequest:(YTGDataRequest*)gdataRequest 
                        method:(NSString*)httpMethod 
                        parser:(id)parser 
                        responseBlock:(id)responseBlock 
                        errorBlock:(void(^)(NSError *error))errorBlock
{
    [gdataRequest retain];
    [httpMethod retain];
    [parser retain];
    [responseBlock retain];
    [errorBlock retain];
    
    GTMOAuth2Authentication *authentication = [gdataRequest authentication];

    if (authentication == nil) {
        // is "YTUserAuth", but that doesn't exist? This function decompiled SO poorly
        authentication = [[self valueForKey:@"userAuthenticator_"] authentication];
    }

    YTGDataRequest *newGDataRequest = gdataRequest;
    // [gdataRequest release];

    NSURL *url = [newGDataRequest URL];
    NSMutableURLRequest *request = [NSURLRequest defaultMutableRequestWithURL:url];
    // [url release];

    // [request addValue:@"2.1" forHTTPHeaderField:@"GData-Version"];
    [request setHTTPMethod:httpMethod];
    // [httpMethod release];
    [request setHTTPBody:[newGDataRequest body]];
    [request addValue:@"application/json; charset=utf-8" forHTTPHeaderField:@"Content-Type"];
    // [request addValue:@"application/atom+xml; charset=utf-8" forHTTPHeaderField:@"Content-Type"];

    // Useragent smuggling
    NSString *userAgent = objc_getAssociatedObject(gdataRequest, "_userAgent");
    if (userAgent != nil) {
        [request addValue:userAgent forHTTPHeaderField:@"OV-User-Agent"];
        // [userAgent release];
    }

    [(YTDeviceAuthorizer*)[self valueForKey:l(@"deviceAuthorizer")] signURLRequest:request completionBlock:^(NSError *error) {
        // w h a t
        if (error != nil) {
            errorBlock(nil);
        } else {
            [self performHTTPRequest:request withAuthorizer:authentication parser:parser responseBlock:responseBlock errorBlock:errorBlock];
        }
    }];

    [parser release];
    [responseBlock release];
    [errorBlock release];
    
}

%end

@interface PendingRequestKey

-(id)keyWithRequest:(id)a3 authorizer:(id)a4;

@end

// i hate you youtube for not writing this correctly!!!!
%hook YTBaseService

-(void)performHTTPRequest:(id)request withAuthorizer:(id)withAuthorizer completionBlock:(id)completionBlock
{
    if ([version() isEqualToString:@"1.0.0"] || [version() isEqualToString:@"1.0.1"]) {
        return %orig;
    } else {
        id copiedCompletionBlock = [completionBlock copy];

        NSBlockOperation *operation =
        [NSBlockOperation blockOperationWithBlock:^{

            id requestKey =
            [%c(PendingRequestKey) keyWithRequest:request authorizer:withAuthorizer];

            id completionBlock2 = [copiedCompletionBlock autorelease];

            NSMutableArray *v6 =
            [NSMutableArray arrayWithObject:completionBlock2];

            [[self valueForKey:l(@"pendingRequests")]
                setObject:v6 forKey:requestKey];

            GTMHTTPFetcher *fetcher =
            [[self valueForKey:l(@"httpFetcherService")]
                fetcherWithRequest:request];

            [fetcher setAuthorizer:withAuthorizer];

            [fetcher beginFetchWithCompletionHandler:
            ^(NSData *data, NSError *error) {

                for (void (^block)(NSData *, NSError *) in v6) {
                    block(data, error);
                }

                [(NSMutableDictionary*)
                [self valueForKey:l(@"pendingRequests")]
                removeObjectForKey:requestKey];
            }];
        }];

        [[NSOperationQueue mainQueue] addOperation:operation];
    }
}
%end