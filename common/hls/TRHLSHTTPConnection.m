#import "TRHLSHTTPConnection.h"
#include <Foundation/NSRange.h>
#import "TRHLSHTTPServer.h"
#import "lib/cocoahttpserver/HTTPMessage.h"
#import "lib/cocoahttpserver/HTTPResponse.h"
#import "lib/cocoahttpserver/DDNumber.h"

@implementation TRHLSHTTPConnection

- (NSObject<TRHTTPResponse> *)httpResponseForMethod:(NSString *)method URI:(NSString *)path
{
	NSString *cmpPath = [path componentsSeparatedByString:@"?"][0];
	NSLog(@"path -> %@", cmpPath);
	
	if ([cmpPath isEqualToString:@"/master.m3u8"])
	{
		return [[[TRHTTPDataResponse alloc] initWithData:((TRHLSHTTPServer*)self->server).hlsManifest] autorelease];
	}

	return [[[TRHTTPDataResponse alloc] initWithData:[@"tubereplacer hls player hack" dataUsingEncoding:NSUTF8StringEncoding]] autorelease];
}

-(NSDictionary*)httpResponseHeaders {
	return @{
		@"Connection":@"close",
	};
}

@end