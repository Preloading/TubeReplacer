#import "lib/cocoahttpserver/HTTPServer.h"

@interface TRHLSHTTPServer : TRHTTPServer
@property (nonatomic, assign) NSData *hlsManifest;
@end