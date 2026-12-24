// memory management amiright?
// this is here since running the thread for the HTTPServer retains the TRSabrStream, which prevents it from being deallocated ever.
// Shoving it into a runner will allow me to be able to both deallocate TRSabrStream and stop this.
#import "common/hls/TRHLSHTTPServer.h"
#import <Foundation/Foundation.h>

@interface TRHLSHTTPServerRunner : NSObject {
    NSThread *thread;
    BOOL isHTTPServerReady;
    BOOL isStopping;
}
@property (nonatomic, retain) TRHLSHTTPServer *httpServer;
@property (nonatomic, assign) uint16_t port;

-(void)startWithManifestData:(NSData*)manifestData;
-(void)stop;
// -(void)restart;

@end