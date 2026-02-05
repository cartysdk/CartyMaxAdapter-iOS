
#import "CartyMaxAppOpen.h"
#import <CartySDK/CartySDK.h>

@interface CartyMaxAppOpen()<CTAppOpenAdDelegate>

@property (nonatomic,strong)CTAppOpenAd *appOpenAd;
@property (nonatomic,weak)id<MAAppOpenAdapterDelegate> delegate;
@end

@implementation CartyMaxAppOpen

- (void)loadWithParameters:(nonnull id<MAAdapterResponseParameters>)parameters andNotify:(nonnull id<MAAppOpenAdapterDelegate>)delegate
{
    self.delegate = delegate;
    NSString *pid = parameters.thirdPartyAdPlacementIdentifier;
    self.appOpenAd = [[CTAppOpenAd alloc] init];
    self.appOpenAd.placementid = pid;
    self.appOpenAd.delegate = self;
    if([parameters.localExtraParameters valueForKey:@"Carty_isMute"])
    {
        self.appOpenAd.isMute = [parameters.localExtraParameters[@"Carty_isMute"] boolValue];
    }
    [self.appOpenAd loadAd];
}

- (void)showWithViewController:(UIViewController *)viewController
{
    if([self.appOpenAd isReady])
    {
        [self.appOpenAd showAd:viewController];
    }
    else
    {
        [self.delegate didFailToDisplayAppOpenAdWithError:MAAdapterError.adExpiredError];
    }
}

- (void)CTOpenAdDidLoad:(nonnull CTAppOpenAd *)ad {
    [self.delegate didLoadAppOpenAd];
}

- (void)CTOpenAdDidShow:(nonnull CTAppOpenAd *)ad { 
    [self.delegate didDisplayAppOpenAd];
}

- (void)CTOpenAdLoadFail:(nonnull CTAppOpenAd *)ad withError:(nonnull NSError *)error { 
    [self.delegate didFailToLoadAppOpenAdWithError:[MAAdapterError errorWithNSError:error]];
}

- (void)CTOpenAdShowFail:(nonnull CTAppOpenAd *)ad withError:(nonnull NSError *)error { 
    [self.delegate didFailToDisplayAppOpenAdWithError:[MAAdapterError errorWithNSError:error]];
}

- (void)CTOpenAdDidClick:(nonnull CTAppOpenAd *)ad {
    [self.delegate didClickAppOpenAd];
}

- (void)CTOpenAdDidDismiss:(nonnull CTAppOpenAd *)ad {
    [self.delegate didHideAppOpenAd];
}


@end
