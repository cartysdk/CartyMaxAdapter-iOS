
#import "CartyMaxInterstitial.h"
#import <CartySDK/CartySDK.h>

@interface CartyMaxInterstitial()<CTInterstitialAdDelegate>

@property (nonatomic,strong) CTInterstitialAd *interstitialAd;
@property (nonatomic,weak)id<MAInterstitialAdapterDelegate> delegate;
@end

@implementation CartyMaxInterstitial

- (void)loadWithParameters:(nonnull id<MAAdapterResponseParameters>)parameters andNotify:(nonnull id<MAInterstitialAdapterDelegate>)delegate
{
    self.delegate = delegate;
    NSString *pid = parameters.thirdPartyAdPlacementIdentifier;
    self.interstitialAd = [[CTInterstitialAd alloc] init];
    self.interstitialAd.placementid = pid;
    self.interstitialAd.delegate = self;
    if([parameters.localExtraParameters valueForKey:@"Carty_isMute"])
    {
        self.interstitialAd.isMute = [parameters.localExtraParameters[@"Carty_isMute"] boolValue];
    }
    [self.interstitialAd loadAd];
}

- (void)showWithViewController:(UIViewController *)viewController
{
    if([self.interstitialAd isReady])
    {
        [self.interstitialAd showAd:viewController];
    }
    else
    {
        [self.delegate didFailToDisplayInterstitialAdWithError:MAAdapterError.adExpiredError];
    }
}

- (void)CTInterstitialAdDidLoad:(nonnull CTInterstitialAd *)ad
{
    [self.delegate didLoadInterstitialAd];
}

- (void)CTInterstitialAdDidShow:(nonnull CTInterstitialAd *)ad
{
    [self.delegate didDisplayInterstitialAd];
}

- (void)CTInterstitialAdLoadFail:(nonnull CTInterstitialAd *)ad withError:(nonnull NSError *)error
{
    [self.delegate didFailToLoadInterstitialAdWithError:[MAAdapterError errorWithNSError:error]];
}

- (void)CTInterstitialAdShowFail:(nonnull CTInterstitialAd *)ad withError:(nonnull NSError *)error
{
    
    [self.delegate didFailToDisplayInterstitialAdWithError:[MAAdapterError errorWithNSError:error]];
}

- (void)CTInterstitialAdDidClick:(nonnull CTInterstitialAd *)ad
{
    [self.delegate didClickInterstitialAd];
}

- (void)CTInterstitialAdDidDismiss:(nonnull CTInterstitialAd *)ad
{
    [self.delegate didHideInterstitialAd];
}

@end
