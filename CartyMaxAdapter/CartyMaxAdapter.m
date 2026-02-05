
#import "CartyMaxAdapter.h"
#import <CartySDK/CartySDK.h>
#import "CartyMaxInterstitial.h"
#import "CartyMaxAppOpen.h"
#import "CartyMaxBanner.h"
#import "CartyMaxNative.h"
#import "CartyMaxRewarded.h"


@interface CartyMaxAdapter()<MAInterstitialAdapter,MAAppOpenAdapter,MARewardedAdapter,MAAdViewAdapter,MANativeAdAdapter>
@property (nonatomic,strong)CartyMaxInterstitial *interstitial;
@property (nonatomic,strong)CartyMaxAppOpen *appOpen;
@property (nonatomic,strong)CartyMaxRewarded *rewarded;
@property (nonatomic,strong)CartyMaxBanner *banner;
@property (nonatomic,strong)CartyMaxNative *native;
@end
@implementation CartyMaxAdapter

+ (void)setCOPPAStatus:(BOOL)bo
{
    [[CartyADSDK sharedInstance] setCOPPAStatus:bo];
}

+ (void)setLGPDStatus:(BOOL)bo
{
    [[CartyADSDK sharedInstance] setLGPDStatus:bo];
}

#pragma mark - MAAdapter

- (void)initializeWithParameters:(id<MAAdapterInitializationParameters>)parameters completionHandler:(void (^)(MAAdapterInitializationStatus, NSString *_Nullable))completionHandler
{
    NSString *appid = [parameters.serverParameters al_stringForKey: @"app_id"];
    NSString *userIdentifier = [ALSdk shared].settings.userIdentifier;
    if(userIdentifier && [userIdentifier isKindOfClass:[NSString class]])
    {
        [CartyADSDK sharedInstance].userid = userIdentifier;
    }
    NSNumber *hasUserConsent = [parameters hasUserConsent];
    if(hasUserConsent)
    {
        [[CartyADSDK sharedInstance] setGDPRStatus:([hasUserConsent integerValue] == 1)];
    }
    NSNumber *isDoNotSell = [parameters isDoNotSell];
    if(isDoNotSell)
    {
        [[CartyADSDK sharedInstance] setDoNotSell:([isDoNotSell integerValue] == 1)];
    }
    [CartyADSDK sharedInstance].mediation = @"Max";
    [[CartyADSDK sharedInstance] start:appid completion:^{
        completionHandler(MAAdapterInitializationStatusInitializedSuccess, nil);
    }];
}

- (NSString *)SDKVersion
{
    return [CartyADSDK sdkVersion];
}

- (NSString *)adapterVersion
{
    return @"1.0.0";
}

- (void)destroy
{
    if(self.interstitial)
    {
        self.interstitial = nil;
    }
    if(self.appOpen)
    {
        self.appOpen = nil;
    }
    if(self.rewarded)
    {
        self.rewarded = nil;
    }
    if(self.banner)
    {
        self.banner = nil;
    }
    if(self.native)
    {
        self.native = nil;
    }
}

- (UIViewController *)presentingViewControllerForParameters:(id<MAAdapterResponseParameters>)parameters
{
    return parameters.presentingViewController ?: [ALUtils topViewControllerFromKeyWindow];
}

#pragma mark - MAInterstitialAdapter

- (void)loadInterstitialAdForParameters:(nonnull id<MAAdapterResponseParameters>)parameters andNotify:(nonnull id<MAInterstitialAdapterDelegate>)delegate
{
    self.interstitial = [[CartyMaxInterstitial alloc] init];
    [self.interstitial loadWithParameters:parameters andNotify:delegate];
}

- (void)showInterstitialAdForParameters:(nonnull id<MAAdapterResponseParameters>)parameters andNotify:(nonnull id<MAInterstitialAdapterDelegate>)delegate
{
    if(self.interstitial)
    {
        UIViewController *presentingViewController = [self presentingViewControllerForParameters: parameters];
        [self.interstitial showWithViewController:presentingViewController];
    }
    else
    {
        [delegate didFailToDisplayInterstitialAdWithError:MAAdapterError.adExpiredError];
    }
}

#pragma mark - MAAppOpenAdapter

- (void)loadAppOpenAdForParameters:(id<MAAdapterResponseParameters>)parameters andNotify:(id<MAAppOpenAdapterDelegate>)delegate
{
    self.appOpen = [[CartyMaxAppOpen alloc] init];
    [self.appOpen loadWithParameters:parameters andNotify:delegate];
}

- (void)showAppOpenAdForParameters:(id<MAAdapterResponseParameters>)parameters andNotify:(id<MAAppOpenAdapterDelegate>)delegate
{
    if(self.appOpen)
    {
        UIViewController *presentingViewController = [self presentingViewControllerForParameters: parameters];
        [self.appOpen showWithViewController:presentingViewController];
    }
    else
    {
        [delegate didFailToDisplayAppOpenAdWithError:MAAdapterError.adExpiredError];
    }
}

#pragma mark - MARewardedAdapter

- (void)loadRewardedAdForParameters:(id<MAAdapterResponseParameters>)parameters andNotify:(id<MARewardedAdapterDelegate>)delegate
{
    self.rewarded = [[CartyMaxRewarded alloc] init];
    [self.rewarded loadWithParameters:parameters andNotify:delegate];
}

- (void)showRewardedAdForParameters:(id<MAAdapterResponseParameters>)parameters andNotify:(id<MARewardedAdapterDelegate>)delegate
{
    if(self.rewarded)
    {
        UIViewController *presentingViewController = [self presentingViewControllerForParameters: parameters];
        [self.rewarded showWithViewController:presentingViewController];
    }
    else
    {
        [delegate didFailToDisplayRewardedAdWithError:MAAdapterError.adExpiredError];
    }
}

#pragma mark - MAAdViewAdapter
- (void)loadAdViewAdForParameters:(id<MAAdapterResponseParameters>)parameters
                         adFormat:(MAAdFormat *)adFormat
                        andNotify:(id<MAAdViewAdapterDelegate>)delegate
{
    self.banner = [[CartyMaxBanner alloc] init];
    [self.banner loadWithParameters:parameters adFormat:adFormat andNotify:delegate];
}

#pragma mark - MANativeAdAdapter
- (void)loadNativeAdForParameters:(id<MAAdapterResponseParameters>)parameters andNotify:(id<MANativeAdAdapterDelegate>)delegate
{
    self.native = [[CartyMaxNative alloc] init];
    [self.native loadWithParameters:parameters andNotify:delegate];
}
@end
