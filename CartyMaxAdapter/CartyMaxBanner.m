
#import "CartyMaxBanner.h"
#import <CartySDK/CartySDK.h>

@interface CartyMaxBanner()<CTBannerAdDelegate>

@property (nonatomic,strong)CTBannerAd *bannerAd;
@property (nonatomic,weak)id<MAAdViewAdapterDelegate> delegate;
@end

@implementation CartyMaxBanner

- (void)loadWithParameters:(nonnull id<MAAdapterResponseParameters>)parameters adFormat:(MAAdFormat *)adFormat andNotify:(nonnull id<MAAdViewAdapterDelegate>)delegate
{
    self.delegate = delegate;
    NSString *pid = parameters.thirdPartyAdPlacementIdentifier;
    self.bannerAd = [[CTBannerAd alloc] init];
    self.bannerAd.placementid = pid;
    self.bannerAd.delegate = self;
    if([parameters.localExtraParameters valueForKey:@"Carty_isMute"])
    {
        self.bannerAd.isMute = [parameters.localExtraParameters[@"Carty_isMute"] boolValue];
    }
    if ( adFormat == MAAdFormat.banner )
    {
        self.bannerAd.bannerSize = CTBannerSizeType320x50;
    }
    
    else if ( adFormat == MAAdFormat.mrec )
    {
        self.bannerAd.bannerSize = CTBannerSizeType300x250;
    }
    else
    {
        if([parameters.localExtraParameters valueForKey:@"Carty_BannerSize"])
        {
            self.bannerAd.bannerSize = [parameters.localExtraParameters[@"Carty_BannerSize"] integerValue];
        }
        else
        {
            self.bannerAd.bannerSize = CTBannerSizeType320x50;
        }
    }
    [self.bannerAd loadAd];
}

- (void)CTBannerAdDidLoad:(nonnull CTBannerAd *)ad { 
    [self.delegate didLoadAdForAdView:ad];
}

- (void)CTBannerAdDidShow:(nonnull CTBannerAd *)ad { 
    [self.delegate didDisplayAdViewAd];
}

- (void)CTBannerAdLoadFail:(nonnull CTBannerAd *)ad withError:(nonnull NSError *)error { 
    [self.delegate didFailToLoadAdViewAdWithError:[MAAdapterError errorWithNSError:error]];
}

- (void)CTBannerAdShowFail:(nonnull CTBannerAd *)ad withError:(nonnull NSError *)error { 
    [self.delegate didFailToDisplayAdViewAdWithError:[MAAdapterError errorWithNSError:error]];
}

- (void)CTBannerAdDidClick:(nonnull CTBannerAd *)ad {
    [self.delegate didClickAdViewAd];
}

- (void)CTBannerAdDidClose:(nonnull CTBannerAd *)ad {
}

@end
