#include <Foundation/Foundation.h>
#include "appheaders.h"
#include "general.h"
#include "common/localizer.h"

// -[YTCategoryParser parseElement:error:]
// -[YTGuideFeedController handleEntries: is where categories are requested
//-[YTFeedController maybeMakeNextRequest]


@interface YTCategory : NSObject
{
    NSString *term_;
    NSString *label_;
    NSSet *browsableCountries_;
}

- (id)browsableCountries;
- (id)label;
- (id)term;
- (id)copyWithZone:(struct _NSZone *)fp8;
- (void)dealloc;
- (id)initWithTerm:(id)fp8 label:(id)fp12 browsableCountries:(id)fp16;

@end

@interface YTGuideFeedController (TubeReplacer)
-(void)addCategories;
-(void)addCategoryTerm:(NSString*)term toArray:(NSMutableArray*)categories enabledByDefault:(BOOL)enabledByDefault;
@end

%hook YTGuideFeedController

%new
-(void)addCategoryTerm:(NSString*)term toArray:(NSMutableArray*)categories enabledByDefault:(BOOL)enabledByDefault {
	NSDictionary *preferences = [NSDictionary dictionaryWithContentsOfFile:@"/var/mobile/Library/Preferences/dev.preloading.tubereplacer.preferences.plist"];
	NSArray *browsableCountries = @[@"ar", @"au", @"bd", @"be", @"bg", @"br", @"ca", @"cl", @"co", @"cz", @"de", @"dk", @"dz", @"ee", @"eg", @"es", @"et", @"fi", @"fr", @"gb", @"gr", @"hk", @"hr", @"hu", @"id", @"ie", @"il", @"in", @"ir", @"is", @"it", @"jo", @"jp", @"ke", @"kr", @"lt", @"lv", @"ma", @"mx", @"my", @"ng", @"nl", @"no", @"nz", @"ph", @"pk", @"pl", @"pt", @"ro", @"rs", @"ru", @"sa", @"se", @"sg", @"si", @"sk", @"th", @"tn", @"tr", @"tw", @"tz", @"ua", @"ug", @"us", @"vn", @"ye", @"za"];
	if (![preferences[[NSString stringWithFormat:@"%@BrowseId", term]] isEqualToString:@""] && (enabledByDefault || preferences[[NSString stringWithFormat:@"%@BrowseId", term]])) {
		if (preferences[[NSString stringWithFormat:@"%@Name", term]]) {
			if (!([preferences[[NSString stringWithFormat:@"%@Name", term]] isEqualToString:@""])) {
						[categories addObject:[[[%c(YTCategory) alloc] initWithTerm:term label:preferences[[NSString stringWithFormat:@"%@Name", term]] browsableCountries:browsableCountries] autorelease]];
			}
		} else {
			[categories addObject:[[[%c(YTCategory) alloc] initWithTerm:term label:localizedStringForKeyTR([NSString stringWithFormat:@"category.%@_name", [term lowercaseString]]) browsableCountries:browsableCountries] autorelease]];
		}
	}
}

%new
-(void)addCategories {
	NSMutableArray *categories = [NSMutableArray array];
	
	// TODO: The category fetching relies on the language being set correctly to have them all be translated correctly, we should move this 
	[self addCategoryTerm:@"Film"          toArray:categories enabledByDefault:YES];
	[self addCategoryTerm:@"Autos"         toArray:categories enabledByDefault:YES];
	[self addCategoryTerm:@"Music"         toArray:categories enabledByDefault:YES];
	[self addCategoryTerm:@"Animals"       toArray:categories enabledByDefault:YES];
	[self addCategoryTerm:@"Sports"        toArray:categories enabledByDefault:YES];
	[self addCategoryTerm:@"Travel"        toArray:categories enabledByDefault:NO];
	[self addCategoryTerm:@"Games"         toArray:categories enabledByDefault:YES];
	[self addCategoryTerm:@"Comedy"        toArray:categories enabledByDefault:YES];
	[self addCategoryTerm:@"People"        toArray:categories enabledByDefault:YES];
	[self addCategoryTerm:@"News"          toArray:categories enabledByDefault:YES];
	[self addCategoryTerm:@"Entertainment" toArray:categories enabledByDefault:YES];
	[self addCategoryTerm:@"Education"     toArray:categories enabledByDefault:NO];
	[self addCategoryTerm:@"Howto"         toArray:categories enabledByDefault:YES];
	[self addCategoryTerm:@"Nonprofit"     toArray:categories enabledByDefault:NO];
	[self addCategoryTerm:@"Tech"          toArray:categories enabledByDefault:YES];

	[self handleEntries:categories];
	NSLog(@"categoriesCount_ = %@", [self valueForKey:l(@"categoriesCount")]);
	
	NSLog(@"entryCount = %d", [self entryCount]);
}

// handles subscriptions & categories
- (void)updateViews:(id)a3 {
	

	YTUserAuthenticator *userAuthenticator = nil;
	if ([version() isEqualToString:@"1.0.0"] || [version() isEqualToString:@"1.0.1"]) {
		YTServices *services = [self valueForKey:l(@"services")];
		userAuthenticator = [services userAuthenticator];
	} else {
		userAuthenticator = [self valueForKey:l(@"userAuthenticator")];
	}
	

	// might be GTMOAuth2Authentication, but ID is probably more reliable
	id authentication = [userAuthenticator authentication];
	// NSString *userLang = [%c(YTUtils) userLanguageCode];
	// YTGDataRequest *requestCategories = [%c(YTGDataRequest) requestForCategoriesWithLanguageCode:userLang];

	
	// todo: fuck with -[YTFeedController refresh] and get it to actually finish refreshing.
	[self reset];
	if ( authentication )
	{
		[self loadAccountThumbnail];

		if ([version() isEqualToString:@"1.0.0"] || [version() isEqualToString:@"1.0.1"]) {
			YTGDataRequest *requestSubscriptions = [%c(YTGDataRequest) requestForMySubscriptionsWithAuth:authentication];
			[self makeRequest:requestSubscriptions serviceSelector:@selector(makeMySubscriptionsRequest:responseBlock:errorBlock:)]; // i'm hardcoding the categories so we shouldnt need them
		} else {
			// todo: [(YTGuideEntry*)[self valueForKey:l(@"accountEntry")] setAccessibilityLabel:localizedStringForKey(@"guide.account_loggedin.access")];
			id requestSubscriptions = [(YTGDataRequestFactory*)[self valueForKey:l(@"GDataRequestFactory")] requestForMySubscriptionsWithAuth:authentication];
			[self makeRequest:requestSubscriptions serviceSelector:@selector(makeMySubscriptionsRequest:responseBlock:errorBlock:)]; // i'm hardcoding the categories so we shouldnt need them
		}
		// [self makeRequest:requestSubscriptions serviceSelector:@selector(makeMySubscriptionsRequest:responseBlock:errorBlock:) extraRequest:requestCategories extraServiceSelector:@selector(makeCategoriesRequest:responseBlock:errorBlock:)];
	} else {
		[self addCategories];
	}
	// else
	// {
	// 	[self makeRequest:requestCategories serviceSelector:@selector(makeCategoriesRequest:responseBlock:errorBlock:)];
	// }

	// give hardcoded categories :3
	// NSLog(@"my country is %@", [%c(YTUtils) userCountryCode]);

	
}

-(void) handleEntries:(NSArray*)entries
{
	%orig;
	if ([entries count] == 0) { // todo: this may break if someone disables every single category, but why would you???
		[self addCategories];
		return;
	}

	if ([entries[0] isKindOfClass:[%c(YTSubscription) class]]) {
		[self addCategories];
	}
}

// 2.0
-(void)authenticationDidChangeWithAuth:(id)authentication
{
	[self setValue:@(authentication != nil) forKey:@"_isAuthenticated"];
	[self setValue:@([(NSNumber*)[self valueForKey:@"_authenticationChangedCount"] intValue]+1) forKey:@"_authenticationChangedCount"];

	if ([[self valueForKey:@"_isAuthenticated"] intValue] == 1)
	{
		YTGDataRequestFactory *GDataRequestFactory = [self valueForKey:@"_GDataRequestFactory"];
		id guideTableView = [(YTGuideTableView*)[self valueForKey:@"_guideTableView"] cellForAccount];
		[self updateAccountCell:guideTableView];
		YTGuideEntry *accountEntry = [self valueForKey:@"_accountEntry"];
		NSString *accessibilityText = localizedStringForKey(@"guide.account_loggedin.access");
		[accountEntry setAccessibilityLabel:accessibilityText];
		id subscriptionsRequest = [GDataRequestFactory requestForMySubscriptionsWithAuth:authentication];
		[self makeRequest:subscriptionsRequest serviceSelector:@selector(makeMySubscriptionsRequest:responseBlock:errorBlock:)];
	} else {
		[self addCategories];
	}
}

// 2.1.0
-(void)authenticationDidChange:(id)authentication withParams:(id)params
{
	[self setValue:@(authentication != nil) forKey:@"_isAuthenticated"];
	YTUserProfile *userProfile = [self valueForKey:l(@"authenticatedUserProfile")];
	[self setValue:nil forKey:l(@"authenticatedUserProfile")];
	[userProfile release];
	[self setValue:@([(NSNumber*)[self valueForKey:@"_authenticationChangedCount"] intValue]+1) forKey:@"_authenticationChangedCount"];

	if ([[self valueForKey:@"_isAuthenticated"] intValue] == 1)
	{
		[self retrieveAuthenticatedUserProfile];
		YTGDataRequestFactory *GDataRequestFactory = [self valueForKey:@"_GDataRequestFactory"];
		id guideTableView = [(YTGuideTableView*)[self valueForKey:@"_guideTableView"] cellForAccount];
		[self updateAccountCell:guideTableView];
		YTGuideEntry *accountEntry = [self valueForKey:@"_accountEntry"];
		NSString *accessibilityText = localizedStringForKey(@"guide.account_loggedin.access");
		[accountEntry setAccessibilityLabel:accessibilityText];
		id subscriptionsRequest = [GDataRequestFactory requestForMySubscriptionsWithAuth:authentication];
		[self makeRequest:subscriptionsRequest serviceSelector:@selector(makeMySubscriptionsRequest:responseBlock:errorBlock:)];
	} else {
		[self addCategories];
	}
}

%end