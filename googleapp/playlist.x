// playlist.x
// TubeReplacer
//
// Playlist-related hooks

#import <Foundation/Foundation.h>
#include "appheaders.h"
#include "Translators/TRTranslators.h"
#include "Translators/TRContinuation.h"
#include "general.h"

#pragma mark - Request Building

%hook YTGDataRequest

+(id)requestForPlaylistsWithChannelID:(id)channelId {
    return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                 authentication:nil 
                           body:[TRRequestBuilder browseBodyWithId:channelId 
                                                            params:@"EglwbGF5bGlzdHPyBgQKAkIA" 
                                                            client:[YoutubeClientType webMobileClient]]];
}

+(id)requestForPlaylistVideosWithURL:(NSString*)playlistId {
    NSString *browseId = [NSString stringWithFormat:@"VL%@", playlistId];
    return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                 authentication:nil 
                           body:[TRRequestBuilder browseBodyWithId:browseId 
                                                            params:nil 
                                                            client:[YoutubeClientType webMobileClient]]];
}

+(id)requestForMyPlaylistVideosWithURL:(NSString*)playlistId authentication:(id)authentication {
    NSString *browseId = [NSString stringWithFormat:@"VL%@", playlistId];
    return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                 authentication:authentication 
                           body:[TRRequestBuilder browseBodyWithId:browseId 
                                                            params:nil 
                                                            client:[YoutubeClientType webMobileClient]]];
}

+(id)requestToAddToWatchLaterWithVideoID:(NSString*)videoId authentication:(id)authentication {
    return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse/edit_playlist?prettyPrint=false"] 
                 authentication:authentication 
                           body:[TRRequestBuilder addVideoToPlaylistBodyWithVideoIds:@[videoId] 
                                                            playlistId:@"WL" 
                                                            client:[YoutubeClientType webMobileClient]]];
}

+(id)requestToAddToPlaylistWithVideoID:(NSString*)videoId contentURL:(id)contentURL auth:(id)authentication
{
  return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse/edit_playlist?prettyPrint=false"] 
                 authentication:authentication 
                           body:[TRRequestBuilder addVideoToPlaylistBodyWithVideoIds:@[videoId] 
                                                            playlistId:contentURL
                                                            client:[YoutubeClientType webMobileClient]]];
}


+(id)requestToAddPlaylistWithTitle:(NSString*)title description:(NSString*)description isPrivate:(BOOL)isPrivate auth:(id)authentication
{
    NSString *visibilityType = @"PUBLIC";
    if (isPrivate) {
        visibilityType = @"PRIVATE";
    }
    return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/playlist/create?prettyPrint=false"] 
                 authentication:authentication
                           body:[TRRequestBuilder createPlaylistWithTitle:title
                                                            description:description
                                                            visibilityType:visibilityType
                                                            client:[YoutubeClientType webMobileClient]]];
}


%end

%hook YTGDataRequestFactory

-(id)requestForPlaylistsWithChannelID:(id)channelId {
    return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                 authentication:nil 
                           body:[TRRequestBuilder browseBodyWithId:channelId 
                                                            params:@"EglwbGF5bGlzdHPyBgQKAkIA" 
                                                            client:[YoutubeClientType webMobileClient]]];
}

-(id)requestForPlaylistVideosWithURL:(NSString*)playlistId {
    NSString *browseId = [NSString stringWithFormat:@"VL%@", playlistId];
    return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                 authentication:nil 
                           body:[TRRequestBuilder browseBodyWithId:browseId 
                                                            params:nil 
                                                            client:[YoutubeClientType webMobileClient]]];
}

-(id)requestForMyPlaylistVideosWithURL:(NSString*)playlistId authentication:(id)authentication {
    NSString *browseId = [NSString stringWithFormat:@"VL%@", playlistId];
    return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                 authentication:authentication 
                           body:[TRRequestBuilder browseBodyWithId:browseId 
                                                            params:nil 
                                                            client:[YoutubeClientType webMobileClient]]];
}

-(id)requestToAddToWatchLaterWithVideoID:(NSString*)videoId authentication:(id)authentication {
    return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse/edit_playlist?prettyPrint=false"] 
                 authentication:authentication 
                           body:[TRRequestBuilder addVideoToPlaylistBodyWithVideoIds:@[videoId] 
                                                            playlistId:@"WL" 
                                                            client:[YoutubeClientType webMobileClient]]];
}

-(id)requestToAddToPlaylistWithVideoID:(NSString*)videoId contentURL:(id)contentURL auth:(id)authentication
{
  return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse/edit_playlist?prettyPrint=false"] 
                 authentication:authentication 
                           body:[TRRequestBuilder addVideoToPlaylistBodyWithVideoIds:@[videoId] 
                                                            playlistId:contentURL
                                                            client:[YoutubeClientType webMobileClient]]];
}

-(id)requestToAddPlaylistWithTitle:(NSString*)title description:(NSString*)description isPrivate:(BOOL)isPrivate auth:(id)authentication
{
    NSString *visibilityType = @"PUBLIC";
    if (isPrivate) {
        visibilityType = @"PRIVATE";
    }
    return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/playlist/create?prettyPrint=false"] 
                 authentication:authentication
                           body:[TRRequestBuilder createPlaylistWithTitle:title
                                                            description:description
                                                            visibilityType:visibilityType
                                                            client:[YoutubeClientType webMobileClient]]];
}

-(id)requestForPlaylistVideosWithPlaylistID:(NSString*)playlistId {
    NSString *browseId = [NSString stringWithFormat:@"VL%@", playlistId];
    return [self requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                 authentication:nil 
                           body:[TRRequestBuilder browseBodyWithId:browseId 
                                                            params:nil 
                                                            client:[YoutubeClientType webMobileClient]]];
}
%end

#pragma mark - Request Dispatch

%hook YTGDataService

-(void)makeMyPlaylistsRequest:(id)request responseBlock:(id)responseBlock errorBlock:(id)errorBlock {
    // Rebuild request with channelID from authentication
    id actualRequest = nil;
    if ([[request valueForKey:l(@"URL")] isKindOfClass:[TRContinuation class]]) {
        TRContinuation *continuation = [request valueForKey:l(@"URL")];
        if ([version() isEqualToString:@"1.0.0"] || [version() isEqualToString:@"1.0.1"]) {
            actualRequest = [%c(YTGDataRequest) requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                authentication:nil // i hope this wont cause issues... 
                body:[TRRequestBuilder continueWithContext:[continuation token]
                        client:[YoutubeClientType webMobileClient]]];
        } else {
            actualRequest = [(YTGDataRequestFactory*)[self valueForKey:l(@"GDataRequestFactory")] requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                authentication:nil // i hope this wont cause issues... 
                body:[TRRequestBuilder continueWithContext:[continuation token]
                        client:[YoutubeClientType webMobileClient]]];
        }
        
    } else {
        NSData *body = [TRRequestBuilder browseBodyWithId:[[request authentication] channelID] 
                                               params:@"EglwbGF5bGlzdHPyBgQKAkIA" 
                                               client:[YoutubeClientType webMobileClient]];
        if ([version() isEqualToString:@"1.0.0"] || [version() isEqualToString:@"1.0.1"]) {
            actualRequest = [%c(YTGDataRequest) requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                    authentication:nil 
                            body:body];
        } else {
            actualRequest = [(YTGDataRequestFactory*)[self valueForKey:l(@"GDataRequestFactory")] requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                    authentication:nil 
                            body:body];
        }
    }    
    
    [self makePOSTRequest:actualRequest 
               withParser:[self valueForKey:l(@"playlistPageParser")] 
            responseBlock:responseBlock 
               errorBlock:errorBlock];
}

-(void)makePlaylistsRequest:(id)request responseBlock:(id)responseBlock errorBlock:(id)errorBlock {
    id actualRequest = request;
    if ([[request valueForKey:l(@"URL")] isKindOfClass:[TRContinuation class]]) {
        TRContinuation *continuation = [request valueForKey:l(@"URL")];
        if ([version() isEqualToString:@"1.0.0"] || [version() isEqualToString:@"1.0.1"]) {
            actualRequest = [%c(YTGDataRequest) requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                authentication:nil // i hope this wont cause issues... 
                body:[TRRequestBuilder continueWithContext:[continuation token]
                        client:[YoutubeClientType webMobileClient]]];
        } else {
            actualRequest = [(YTGDataRequestFactory*)[self valueForKey:l(@"GDataRequestFactory")] requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                authentication:nil // i hope this wont cause issues... 
                body:[TRRequestBuilder continueWithContext:[continuation token]
                        client:[YoutubeClientType webMobileClient]]];
        }
        
    }
    [self makePOSTRequest:actualRequest 
               withParser:[self valueForKey:l(@"playlistPageParser")] 
            responseBlock:responseBlock 
               errorBlock:errorBlock];
}

-(void)makePlaylistVideosRequest:(YTGDataRequest*)request responseBlock:(id)responseBlock errorBlock:(id)errorBlock {
    id actualRequest = request;
    if ([[request URL] isKindOfClass:[NSString class]]) {
        if ([version() isEqualToString:@"1.0.0"] || [version() isEqualToString:@"1.0.1"]) {
            actualRequest = [%c(YTGDataRequest) requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                    authentication:nil // i hope this wont cause issues... 
                            body:[TRRequestBuilder continueWithContext:[request URL] 
                                                                client:[YoutubeClientType webMobileClient]]];
        } else {
            actualRequest = [(YTGDataRequestFactory*)[self valueForKey:l(@"GDataRequestFactory")] requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                    authentication:nil // i hope this wont cause issues... 
                            body:[TRRequestBuilder continueWithContext:[request URL] 
                                                                client:[YoutubeClientType webMobileClient]]];
        }
    }
    
    [self makePOSTRequest:actualRequest 
               withParser:[self valueForKey:l(@"videoPageParser")] 
            responseBlock:responseBlock 
               errorBlock:errorBlock];
}

-(void)makeMyPlaylistVideosRequest:(YTGDataRequest*)request responseBlock:(id)responseBlock errorBlock:(id)errorBlock {
    id actualRequest = request;
    if ([[request URL] isKindOfClass:[NSString class]]) {
        if ([version() isEqualToString:@"1.0.0"] || [version() isEqualToString:@"1.0.1"]) {
            actualRequest = [%c(YTGDataRequest) requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                        authentication:nil // i hope this wont cause issues... 
                                body:[TRRequestBuilder continueWithContext:[request URL] 
                                                                client:[YoutubeClientType webMobileClient]]];
        } else {
            actualRequest = [(YTGDataRequestFactory*)[self valueForKey:l(@"GDataRequestFactory")] requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                        authentication:nil // i hope this wont cause issues... 
                                body:[TRRequestBuilder continueWithContext:[request URL] 
                                                                client:[YoutubeClientType webMobileClient]]];
        }
    }
    [self makePOSTRequest:actualRequest 
               withParser:[self valueForKey:l(@"videoPageParser")] 
            responseBlock:responseBlock 
               errorBlock:errorBlock];
}

-(void)makePlaylistRequestWithPlaylistID:(NSString*)playlistId responseBlock:(id)responseBlock errorBlock:(id)errorBlock {
    NSString *browseId = [NSString stringWithFormat:@"VL%@", playlistId];
    id actualRequest = [(YTGDataRequestFactory*)[self valueForKey:l(@"GDataRequestFactory")] requestWithURL:[NSURL URLWithString:@"https://www.youtube.com/youtubei/v1/browse?prettyPrint=false"] 
                        authentication:nil
                                body:[TRRequestBuilder browseBodyWithId:browseId 
                                                            params:nil 
                                                            client:[YoutubeClientType webMobileClient]]];
    [self makePOSTRequest:actualRequest 
               withParser:[self valueForKey:l(@"playlistParser")] 
            responseBlock:responseBlock 
               errorBlock:errorBlock];
}
-(void)makeDeleteFromPlaylistRequestWithEditURL:(NSString*)setVideoId contentURL:(NSString*)playlistId authentication:(id)authentication responseBlock:(void(^)())responseBlock errorBlock:(id)errorBlock {
    id actualRequest = [(YTGDataRequestFactory*)[self valueForKey:l(@"GDataRequestFactory")] requestWithURL:[NSURL URLWithString:@"https://m.youtube.com/youtubei/v1/browse/edit_playlist?prettyPrint=false"] 
                        authentication:nil
                                body:[TRRequestBuilder removeVideoFromPlaylistBodyWithSetVideoIds:@[setVideoId] 
                                                            playlistId:playlistId
                                                            client:[YoutubeClientType webMobileClient]]];

        [self makePOSTRequest:actualRequest 
                withParser:[self valueForKey:l(@"playlistParser")] 
                responseBlock:^() {

    // this system looks pretty broken with my modifications
    // TODO: rewrite the eviction logic?   
    // id refetchVideosRequest = [(YTGDataRequestFactory*)[self valueForKey:l(@"GDataRequestFactory")] requestForMyPlaylistVideosWithURL:playlistId authentication:authentication];
    // [self evictElementsFromCache:[self valueForKey:l(@"videoPageCache")] forRequest:refetchVideosRequest];
    //     v4 = objc_msgSend(
    //             a1: *(id *)((char *)&block->superSelf->deviceAuthorizer_ + 1),
    //             a2: "requestForMyPlaylistsWithAuth:",
    //             block->authentication);
    //     -[YTGDataService evictElementsFromCache:forRequest:](
    //         a1: block->superSelf,
    //         a2: ,
    //         *(YTCache **)((char *)&block->superSelf->subscriptionPageCache_ + 1),
    //         v4);
        
        
                    [self notifyPlaylistDidDelete:playlistId];
                    responseBlock();
                } 
                errorBlock:errorBlock];
}
%end

#pragma mark - Playlist Parsing

%hook YTPlaylistParser 

-(id)parseElement:(NSDictionary*)body error:(NSError *)error {
    // Use unified translator for playlist parsing
    if ([body isKindOfClass:[NSDictionary class]]) {
        TRPlaylistTranslator *translator = [[[TRPlaylistTranslator alloc] init] autorelease];
        NSError *translatorError = nil;
        id playlist = [translator translateJSON:body error:&translatorError];
        
        if (translatorError) {
            NSLog(@"TRPlaylistTranslator error: %@", translatorError);
        }
        
        return playlist;
    }
    
    NSLog(@"YTPlaylistParser: input is not NSDictionary");
    return nil;
}

%end

%hook YTVideoListView

-(void)setVideoCount:(int)videoCount {
    if (videoCount == 2147483647) return;
    return %orig;
}

%end