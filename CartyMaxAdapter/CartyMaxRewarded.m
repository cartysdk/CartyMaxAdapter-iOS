
#import "CartyMaxRewarded.h"
#import <CartySDK/CartySDK.h>

@interface CartyMaxRewarded()<CTRewardedVideoAdDelegate>

@property (nonatomic,strong) CTRewardedVideoAd *rewardedVideoAd;
@property (nonatomic,weak)id<MARewardedAdapterDelegate> delegate;
@end

@implementation CartyMaxRewarded

- (void)loadWithParameters:(nonnull id<MAAdapterResponseParameters>)parameters andNotify:(nonnull id<MARewardedAdapterDelegate>)delegate
{
    self.delegate = delegate;
    NSString *pid = parameters.thirdPartyAdPlacementIdentifier;
    self.rewardedVideoAd = [[CTRewardedVideoAd alloc] init];
    self.rewardedVideoAd.placementid = pid;
    self.rewardedVideoAd.delegate = self;
    if([parameters.localExtraParameters valueForKey:@"Carty_isMute"])
    {
        self.rewardedVideoAd.isMute = [parameters.localExtraParameters[@"Carty_isMute"] boolValue];
    }
    NSString *custom_data = parameters.localExtraParameters[@"custom_data"];
    if(custom_data && [custom_data isKindOfClass:[NSString class]])
    {
        self.rewardedVideoAd.customRewardString = custom_data;
    }
    NSString *userIdentifier = [ALSdk shared].settings.userIdentifier;
    if(userIdentifier && [userIdentifier isKindOfClass:[NSString class]])
    {
        [CartyADSDK sharedInstance].userid = userIdentifier;
    }
    [self.rewardedVideoAd loadAd];
}


- (void)showWithViewController:(UIViewController *)viewController
{
    if([self.rewardedVideoAd isReady])
    {
        
        [self.rewardedVideoAd showAd:viewController];
    }
    else
    {
        [self.delegate didFailToDisplayRewardedAdWithError:MAAdapterError.adExpiredError];
    }
}

- (void)CTRewardedVideoAdDidLoad:(nonnull CTRewardedVideoAd *)ad { 
    [self.delegate didLoadRewardedAd];
}

- (void)CTRewardedVideoAdDidShow:(nonnull CTRewardedVideoAd *)ad { 
    [self.delegate didDisplayRewardedAd];
}

- (void)CTRewardedVideoAdLoadFail:(nonnull CTRewardedVideoAd *)ad withError:(nonnull NSError *)error { 
    [self.delegate didFailToLoadRewardedAdWithError:[MAAdapterError errorWithNSError:error]];
}

- (void)CTRewardedVideoAdShowFail:(nonnull CTRewardedVideoAd *)ad withError:(nonnull NSError *)error { 
    [self.delegate didFailToDisplayRewardedAdWithError:[MAAdapterError errorWithNSError:error]];
}

- (void)CTRewardedVideoAdDidClick:(nonnull CTRewardedVideoAd *)ad {
    [self.delegate didClickRewardedAd];
}

- (void)CTRewardedVideoAdDidDismiss:(nonnull CTRewardedVideoAd *)ad {
    [self.delegate didHideRewardedAd];
}

- (void)CTRewardedVideoAdDidEarnReward:(nonnull CTRewardedVideoAd *)ad rewardInfo:(nonnull NSDictionary *)rewardInfo {
    NSString *rewardedName = rewardInfo[@"rewarded_name"];
    NSInteger rewardedValue = [rewardInfo[@"rewarded_value"] integerValue];
    [self.delegate didRewardUserWithReward:[MAReward rewardWithAmount:rewardedValue label:rewardedName]];
}
@end
