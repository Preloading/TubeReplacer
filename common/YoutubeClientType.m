#import "YoutubeClientType.h"
#include <Foundation/Foundation.h>

@implementation YoutubeClientType

// SABR or itag 18 iirc
+(YoutubeClientType*)webClient {
    YoutubeClientType *client = [[YoutubeClientType alloc] init];
    client.name      = @"web";
    client.nameProto = @"1";
    client.version   = @"2.20260623.01.00";
    client.screen    = @"WATCH_FULL_SCREEN";
    client.useragent = @"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/15.5 Safari/605.1.15,gzip(gfe)";
    client.platform  = @"DESKTOP";

    client.requiresNSig = YES;
    client.usesWebPOToken = YES;
    client.sabrAllowed = YES;
    client.requiresVisitorData = NO;
    client.allowsCookieAuth = YES;
    client.needsExtraPlayerMetadata = NO;

    return client;
}

// SABR, adaptive formats, and itag 18
+(YoutubeClientType*)webMobileClient {
    YoutubeClientType *client = [[YoutubeClientType alloc] init];
    client.name      = @"mweb";
    client.nameProto = @"2";
    client.version   = @"2.20260205.04.01";
    client.osName    = @"iOS";
    client.osVersion = @"18";
    client.platform  = @"MOBILE";

    client.requiresNSig = YES;
    client.usesWebPOToken = YES;
    client.sabrAllowed = YES;
    client.requiresVisitorData = NO;
    client.allowsCookieAuth = YES;
    client.needsExtraPlayerMetadata = NO;

    return client;
}

// +(YoutubeClientType*)webMobileClient {
//     YoutubeClientType *client = [[YoutubeClientType alloc] init];
//     client.name      = @"mweb";
//     client.nameProto = @"2";
//     client.version   = @"2.20250224.01.00";
//     client.osName    = @"Android";
//     client.osVersion = @"11";
//     client.platform  = @"MOBILE";
//     return client;
// }

// requires POT for itag 18 iirc, can't use this anymore
// @deprecated android no longer has any usable streams
+(YoutubeClientType*)androidClient {
    YoutubeClientType *client = [[YoutubeClientType alloc] init];
    client.name      = @"ANDROID";
    client.nameProto = @"3";
    client.version   = @"20.10.38";
    client.osName    = @"Android";
    client.osVersion = @"11";
    client.platform  = @"MOBILE";

    client.requiresNSig = NO;
    client.usesWebPOToken = NO;
    client.sabrAllowed = NO;
    client.requiresVisitorData = NO;
    client.allowsCookieAuth = NO;
    client.needsExtraPlayerMetadata = YES;

    return client;
}

// requires droidguard POTs
// @depricated requires droidguard POTokens which we can't produce
+(YoutubeClientType*)androidVrClient {
    YoutubeClientType *client = [[YoutubeClientType alloc] init];
    client.name      = @"ANDROID_VR";
    client.nameProto = @"28";
    client.version   = @"1.60.19";
    client.osName    = @"Oculus";
    client.osVersion = @"12L";
    client.platform  = @"MOBILE";
    client.requiresNSig = NO;
    client.usesWebPOToken = NO;
    client.sabrAllowed = NO;
    client.requiresVisitorData = YES;
    client.allowsCookieAuth = NO;
    client.needsExtraPlayerMetadata = YES;

    return client;
}

// requires iOS app attest iirc, can't do that on iOS 6
+(YoutubeClientType*)iosClient {
    YoutubeClientType *client = [[YoutubeClientType alloc] init];
    client.name      = @"IOS";
    client.nameProto = @"5";
    client.version   = @"21.08.3";
    client.osName    = @"iPhone";
    client.osVersion = @"18.5.0.22F76";
    client.platform  = @"MOBILE";
    client.requiresNSig = NO;
    client.usesWebPOToken = NO;
    client.sabrAllowed = NO;
    client.requiresVisitorData = NO;
    client.allowsCookieAuth = NO;
    client.needsExtraPlayerMetadata = YES;

    return client;
}

// has OK HLS, no kids videos
+(YoutubeClientType*)visionOSClient {
    YoutubeClientType *client = [[YoutubeClientType alloc] init];
    client.name      = @"VISIONOS";
    client.nameProto = @"101";
    client.version   = @"1.02";
    client.osName    = @"visionOS";
    client.osVersion = @"26.5.23O471";
    client.useragent = @"Mozilla/5.0 (Macintosh; Intel Mac OS X 15_7_3) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0 Safari/605.1.15";

    client.requiresNSig = NO;
    client.usesWebPOToken = NO;
    client.sabrAllowed = NO;
    client.requiresVisitorData = YES;
    client.allowsCookieAuth = NO;
    client.needsExtraPlayerMetadata = YES;
    return client;
}

+(YoutubeClientType*)tvSamsungClient {
    YoutubeClientType *client = [[YoutubeClientType alloc] init];
    client.name        = @"TVHTML5";
    client.version     = @"5.20260707";
    client.nameProto   = @"7";
    client.platform    = @"TV";
    client.deviceMake  = @"Samsung";
    client.deviceModel = @"UKS9800";
    client.useragent   = @"Mozilla/5.0 (SMART-TV; Linux; Tizen 2.4.0) AppleWebKit/538.1 (KHTML, like Gecko) Version/2.4.0 TV Safari/538.1";
    client.osName      = @"Tizen";
    client.osVersion   = @"2.4.0";

    client.requiresNSig = YES;
    client.usesWebPOToken = NO;
    client.sabrAllowed = NO;
    client.requiresVisitorData = YES;
    client.allowsCookieAuth = YES;
    client.needsExtraPlayerMetadata = YES;
    return client;
}

+(YoutubeClientType*)tvSimplyClient {
    YoutubeClientType *client = [[YoutubeClientType alloc] init];
    client.name      = @"TVHTML5_SIMPLY";
    client.version   = @"1.0";
    client.nameProto = @"75";
    client.platform  = @"TV";

    client.requiresNSig = YES;
    client.usesWebPOToken = NO;
    client.needsExtraPlayerMetadata = YES;
    client.sabrAllowed = NO;
    client.requiresVisitorData = YES;
    client.allowsCookieAuth = YES;
    return client;
}

+(YoutubeClientType*)webStudioClient {
    YoutubeClientType *client = [[YoutubeClientType alloc] init];
    client.name      = @"62";// i dont actually know if this will cause a problem or not.
    client.nameProto = @"62";
    client.version   = @"1.20260518.01.00";
    return client;
}

+(YoutubeClientType*)getSelectedClient {
    NSDictionary *preferences = [NSDictionary dictionaryWithContentsOfFile:@"/var/mobile/Library/Preferences/dev.preloading.tubereplacer.preferences.plist"];
    NSString *selectedClientPref = [preferences objectForKey:@"StreamType"]; 
    
    if (selectedClientPref == nil || [selectedClientPref isEqual:[NSNull null]]) {
        // THIS IS ONE OF THE PLACES WHERE THE DEFAULT CLIENT IS SET
        selectedClientPref = @"visionos";
    }

    YoutubeClientType *clientType = [YoutubeClientType webClient];
    if ([selectedClientPref isEqualToString:@"web"]) {
        clientType = [YoutubeClientType webClient]; // just in case
    } else if ([selectedClientPref isEqualToString:@"mweb"]) {
        clientType = [YoutubeClientType webMobileClient];
    } else if ([selectedClientPref isEqualToString:@"visionos"]) {
        clientType = [YoutubeClientType visionOSClient];
    } else if ([selectedClientPref isEqualToString:@"tv_samsung"]) {
        clientType = [YoutubeClientType tvSamsungClient];
    } else if ([selectedClientPref isEqualToString:@"tv_simply"]) {
        clientType = [YoutubeClientType tvSimplyClient];
    } else if ([selectedClientPref isEqualToString:@"tuberepair"])  {
        /*
            hack: custom & tuberepair are special cases where they request different clients, but have 
            extra logic for injecting a custom stream. I completely forgot that this was a thing, so
            this is a bit of a hacky workaround to allow this
        */

        // base client, used for getting video metadata conviently.
        clientType = [YoutubeClientType webMobileClient];
        clientType.usesWebPOToken = NO; // we don't actually care about the video streams when using custom, so lacking POTokens should be OK
        clientType.videoStreamOverride = @"https://tuberepair.uptimetrackers.com/getvideo/%v";
    } else if ([selectedClientPref isEqualToString:@"custom"])  {
        // base client, used for getting video metadata conviently.
        clientType = [YoutubeClientType webMobileClient];
        clientType.usesWebPOToken = NO; // we don't actually care about the video streams when using custom, so lacking POTokens should be OK
        clientType.videoStreamOverride = preferences[@"CustomStreamURL"];
    }
        
    
    return clientType;
}

-(NSDictionary*)makeContext {
    NSMutableDictionary *clientContext = [[NSMutableDictionary alloc] init];
    NSString *userLanguage = [[NSLocale preferredLanguages] objectAtIndex:0];
    // NSLog(@"user language -> %@", userLanguage);
    if ([userLanguage isEqualToString:@"en"] //||
        // [userLanguage isEqualToString:@"fr"]
    ) {
        [clientContext setObject:userLanguage forKey:@"hl"]; // we parse some accessibility data in order to get more accurate view counts, time, etc. These are language dependant.
    } else {
        [clientContext setObject:@"en" forKey:@"hl"];
    }

    NSString *preferredCountry = [[NSLocale currentLocale] objectForKey:NSLocaleCountryCode];
    if ([preferredCountry isEqualToString:@"CN"]) {
        // china is blocked by YT
        preferredCountry = @"US";
    }
    [clientContext setObject:preferredCountry forKey:@"gl"];
    [clientContext setObject:[self name] forKey:@"clientName"];
    [clientContext setObject:[self version] forKey:@"clientVersion"];
    if ([self osName]) {
        [clientContext setObject:[self osName] forKey:@"osName"];
    }
    if ([self osVersion]) {
        [clientContext setObject:[self osVersion] forKey:@"osVersion"];
    }
    if ([self platform]) {
        [clientContext setObject:[self platform] forKey:@"platform"];
    }
    if ([self deviceMake]) {
        [clientContext setObject:[self deviceMake] forKey:@"deviceMake"];
    }
    if ([self deviceModel]) {
        [clientContext setObject:[self deviceModel] forKey:@"deviceModel"];
    }
    if ([self useragent]) {
        [clientContext setObject:[self useragent] forKey:@"userAgent"];
    }
    if ([self configData]) {
        [clientContext setObject:[self configData] forKey:@"configData"];
    }
    
    // there is more, but hopefully this will be fine for now?

    return @{@"client":clientContext};
}
@end
