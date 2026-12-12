#import <Foundation/Foundation.h>

// Youtube accepts a variety of clients, with each having different things they can do
@interface YoutubeClientType : NSObject
@property (nonatomic, strong) NSString *name;
@property (nonatomic, strong) NSString *nameProto;
@property (nonatomic, strong) NSString *version;
@property (nonatomic, strong) NSString *screen;
@property (nonatomic, strong) NSString *deviceMake;
@property (nonatomic, strong) NSString *deviceModel;
@property (nonatomic, strong) NSString *osName;
@property (nonatomic, strong) NSString *osVersion;
@property (nonatomic, strong) NSString *platform;
@property (nonatomic, strong) NSString *useragent;
@property (nonatomic, strong) NSDictionary *configData;
@property (nonatomic, strong) NSString *videoStreamOverride;
@property (nonatomic, assign) bool requiresNSig;
@property (nonatomic, assign) bool requiresVisitorData;
@property (nonatomic, assign) bool allowsCookieAuth;
@property (nonatomic, assign) bool needsExtraPlayerMetadata;
@property (nonatomic, assign) bool usesWebPOToken;
@property (nonatomic, assign) bool sabrAllowed;

// web
+(YoutubeClientType*)webClient;
+(YoutubeClientType*)webMobileClient;
// +(YoutubeRequestClient*)webEmbeddedPlayer;

+(YoutubeClientType*)visionOSClient;
// +(YoutubeRequestClient*)webScreenEmbed;
// +(YoutubeRequestClient*)webCreator;
+(YoutubeClientType*)webStudioClient;

// deprecated
+(YoutubeClientType*)iosClient;
+(YoutubeClientType*)androidClient;
+(YoutubeClientType*)androidVrClient;

+(YoutubeClientType*)getSelectedClient;
-(NSDictionary*)makeContext;
@end