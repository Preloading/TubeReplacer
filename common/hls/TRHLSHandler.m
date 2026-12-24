#include "TRHLSHandler.h"
#import "common/YoutubeClientType.h"
#include <Foundation/NSString.h>
#import "common/challengesolver/challengesolver.h"
#import "common/challengesolver/challengesolver-nsig.h"
#import "common/preferences.h"


@implementation TRHLSHandler
-(instancetype)initWithHLSUrl:(NSString*)streamURL {
    self = [super init];
    self.manifestURL = streamURL;
    return self;
}

+(BOOL)itagAllowed:(int)itag {
    NSDictionary *preferences = [NSDictionary dictionaryWithContentsOfFile:@"/var/mobile/Library/Preferences/dev.preloading.tubereplacer.preferences.plist"];
    switch (itag) {
        // 144p
        case 91:
        case 269:
        if (PreferencesBoolValue(preferences, @"allowquality_tiny", YES)) {
            return YES;
        }
        break;
        case 92:
        case 229:
        if (PreferencesBoolValue(preferences, @"allowquality_small", YES)) {
            return YES;
        }
        break;
        case 93:
        case 230:
        if (PreferencesBoolValue(preferences, @"allowquality_medium", YES)) {
            return YES;
        }
        break;
        case 94:
        case 231:
        if (PreferencesBoolValue(preferences, @"allowquality_large", YES)) {
            return YES;
        }
        break;
        case 95:
        case 300:
        case 232:
        case 311:
        if (PreferencesBoolValue(preferences, @"allowquality_hd720", YES)) {
            return YES;
        }
        break;
        case 96:
        case 301:
        case 270:
        case 312:
        if (PreferencesBoolValue(preferences, @"allowquality_hd1080", YES)) {
            return YES;
        }
        break;
    }
    return NO;
}

-(NSString*)formatManifest:(NSString*)originalManifest doFormatFiltering:(BOOL)formatFiltering {
    NSDictionary *preferences = [NSDictionary dictionaryWithContentsOfFile:@"/var/mobile/Library/Preferences/dev.preloading.tubereplacer.preferences.plist"];
    NSCharacterSet *separator = [NSCharacterSet newlineCharacterSet];
    NSArray *elements = [originalManifest componentsSeparatedByCharactersInSet:separator];
    NSLog(@"aaaaaaaa");

    // language stuff
    NSString *language = [[NSLocale preferredLanguages] firstObject];
    int idx = -1;
    NSMutableArray *xStreamInf = [NSMutableArray array];
    NSMutableArray *xMedia = [NSMutableArray array];
    bool has_removed_original = false;
    for (NSString *element in elements) {
        idx++;
        if ([element hasPrefix:@"#EXT-X-STREAM-INF:"]) {
            NSString *streamUrl = elements[idx+1];

            NSArray *splitURL = [streamUrl componentsSeparatedByString:@"/"];
            for (int i = 0; i<[splitURL count]; i++) {
                if ([splitURL[i] isEqualToString:@"itag"]) {
                    int itag = [splitURL[i+1] intValue];
                    NSLog(@"i -> %@", splitURL);
                    BOOL isItagAllowed = [TRHLSHandler itagAllowed:itag];
                    if (isItagAllowed || !formatFiltering) {
                        // OK
                        [xStreamInf addObject:element];
                        [xStreamInf addObject:streamUrl];
                    }
                }
            }
        } else if ([element hasPrefix:@"#EXT-X-MEDIA:"]) {
            if ([element rangeOfString:@" - dubbed-auto\""].location != NSNotFound) {
                continue; // its really bad
            }

            
            if ([element rangeOfString:@" - dubbed\""].location != NSNotFound) {
                if (!PreferencesBoolValue(preferences, @"UseDubbedAudio", true)) {
                    continue;
                }
                if ([element rangeOfString:[NSString stringWithFormat:@"LANGUAGE=\"%@\"", language]].location != NSNotFound) {
                    has_removed_original = true;
                    for (NSString *to_cleanse in xMedia) {
                        // original_audio_ids are ordered in reverse
                        if ([to_cleanse rangeOfString:@" - original\""].location != NSNotFound) {
                            [xMedia removeObject:to_cleanse];
                        }
                    }
                } else { 
                    continue;
                }
            }
            

            if ([element rangeOfString:@" - original\""].location != NSNotFound) {
                if (has_removed_original) {
                    continue;
                }
            }



            [xMedia addObject:element];
            

            // NSLog(@"components -> %@", components);
        }
    }

    if (xStreamInf.count == 0 && formatFiltering) {
        return [self formatManifest:originalManifest doFormatFiltering:NO];
    }

    NSMutableString *newPlaylist = [NSMutableString string];
    [newPlaylist appendString:@"#EXTM3U\n#EXT-X-INDEPENDENT-SEGMENTS\n"];
    for (NSString *xMediaElement in xMedia) {
        [newPlaylist appendFormat:@"%@\n", xMediaElement];
    }

    for (NSString *xStreamInfElement in xStreamInf) {
        [newPlaylist appendFormat:@"%@\n", xStreamInfElement];
    }
    
    NSLog(@"newPlaylist -> %@", newPlaylist);
    // store the M3U8 in a file

    return newPlaylist;
}

-(NSData*)getManifest:(NSString*)manifestURL {
    YoutubeClientType *client = [YoutubeClientType getSelectedClient];
    NSString *hlsStreamURL = manifestURL;

    if (client.requiresNSig) {
        NSString *decipheredURL = [[TRPOTokenSolver sharedInstance] decipherUrl:hlsStreamURL signatureCipher:nil];
        if (decipheredURL) {
            hlsStreamURL = decipheredURL;
        }
    }
    
    // this sux, it gives me fucking dubbed feeds, so i get to select the dubbed one out.
    NSURLRequest *request = [NSURLRequest requestWithURL:[NSURL URLWithString:hlsStreamURL]];
    NSURLResponse *response = nil;
    NSError *error = nil;

    // This call blocks the thread, so bad. In this case I *could* bother fixing it, but i"m lazy :)
    NSData *data = [NSURLConnection sendSynchronousRequest:request
                                        returningResponse:&response
                                                    error:&error];

    if (data != nil && error == nil) {
        // Handle success
        // data:application/vnd.apple.mpegurl;base64,
        NSString *result = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
        NSLog(@"original HLS manifest -> %@", result);

        // Parse the M3U8 to remove bad audio :)
        NSString *newManifest = [self formatManifest:result doFormatFiltering:YES];
        NSLog(@"new manifest -> %@", newManifest);
        return [newManifest dataUsingEncoding:NSUTF8StringEncoding];

    } else {
        // Handle error
        NSLog(@"Error fetching HLS Playlist: %@", error.localizedDescription);
        return nil;
    }
}


- (void)applicationDidBecomeActive:(NSNotification *)notification {
    if (self.isStreamActive) {
        NSURL *requestURL = [NSURL URLWithString:[NSString stringWithFormat:@"http://127.0.0.1:%u", self.httpServerRunner.port]];

        NSMutableURLRequest *request = [[[NSMutableURLRequest alloc] initWithURL:requestURL] autorelease];
        [request setTimeoutInterval:0.5];

        [NSURLConnection sendAsynchronousRequest:request queue:[NSOperationQueue mainQueue] completionHandler:^(NSURLResponse *urlResponse, NSData *response, NSError *error) {
            if (error) {
                    NSLog(@"reloading player...");
                    [self.httpServerRunner stop];
                    [self.httpServerRunner startWithManifestData:self.manifestData];
                    self.reloadPlayerFunction();
            }
        }];
    }
}

-(void)start {
    // fetching manifest plus modifying
    self.manifestData = [self getManifest:self.manifestURL];
    if (self.manifestData == nil) {
        self.isStreamBad = YES;
        return;
    }

    // http server stuff
    self.httpServerRunner = [[[TRHLSHTTPServerRunner alloc] init] autorelease];
    [self.httpServerRunner startWithManifestData:self.manifestData];

    self.isStreamActive = YES;

    [[NSNotificationCenter defaultCenter]
        addObserver:self
        selector:@selector(applicationDidBecomeActive:)
        name:UIApplicationDidBecomeActiveNotification
        object:nil];
}

-(void)cleanup {
    NSLog(@"cleanup called!");
    self.isStreamActive = false;
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
    if (_httpServerRunner) {
        [_httpServerRunner stop];
        [_httpServerRunner release];
    }
    if (_manifestData)
        [_manifestData release];

    _manifestData = nil;
}

-(void)dealloc {
    NSLog(@"deallocating!!!");
    [self cleanup];
    if (_manifestURL)
        [_manifestURL release];
    _manifestURL = nil;

    [super dealloc];
}

// ============== YTStream (GData) compatibility ======================
-(NSURL*)URL {
    return [NSURL URLWithString:[NSString stringWithFormat:@"http://127.0.0.1:%u/master.m3u8", self.httpServerRunner.port]];
}

-(int)format {
    return 4;
}

-(BOOL)encrypted {
    return NO;
}

-(BOOL)isWidevine {
    return NO;
}
@end