#include <Foundation/Foundation.h>
#import "TRHLSHTTPServerRunner.h"

@interface TRHLSHandler : NSObject
// HTTP server used for serving HLS content
@property (nonatomic, strong) TRHLSHTTPServerRunner *httpServerRunner;
@property (nonatomic, strong) NSThread *httpServerThread;

// hls info (wow)
@property (nonatomic, strong) NSString *manifestURL;
@property (nonatomic, strong) NSData *manifestData;

// player callbacks
@property (nonatomic, copy) void (^reloadPlayerFunction)();

@property(nonatomic, retain) NSOperationQueue *networkQueue;

@property (nonatomic, assign) BOOL isStreamBad;
@property (nonatomic, assign) BOOL isStreamActive;
@property (nonatomic, assign) BOOL isHTTPServerReady;

-(instancetype)initWithHLSUrl:(NSString*)streamURL;
-(void)start;

// YTStream compatibility
-(NSURL*)URL;
-(int)format;
-(BOOL)encrypted;
-(BOOL)isWidevine;
@end