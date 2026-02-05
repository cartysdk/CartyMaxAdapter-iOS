
#import "CartyMaxNative.h"
#import <CartySDK/CartySDK.h>
#import "CartyMaxNativeAd.h"

@interface CartyMaxNative()<CTNativeAdDelegate>

@property (nonatomic,strong) CTNativeAd *nativeAd;
@property (nonatomic,weak)id<MANativeAdAdapterDelegate> delegate;
@end

@implementation CartyMaxNative

- (void)loadWithParameters:(nonnull id<MAAdapterResponseParameters>)parameters andNotify:(nonnull id<MANativeAdAdapterDelegate>)delegate
{
    self.delegate = delegate;
    NSString *pid = parameters.thirdPartyAdPlacementIdentifier;
    self.nativeAd = [[CTNativeAd alloc] init];
    self.nativeAd.placementid = pid;
    self.nativeAd.delegate = self;
    if([parameters.localExtraParameters valueForKey:@"Carty_isMute"])
    {
        self.nativeAd.isMute = [parameters.localExtraParameters[@"Carty_isMute"] boolValue];
    }
    [self.nativeAd loadAd];
}

- (void)CTNativeAdDidLoad:(nonnull CTNativeAd *)ad
{
    CartyMaxNativeAd *maxNativeAd = [[CartyMaxNativeAd alloc] initWithFormat:MAAdFormat.native builderBlock:^(MANativeAdBuilder * _Nonnull builder) {
        builder.title = ad.title;
        builder.body = ad.desc;
        builder.callToAction = ad.ctaText;
        builder.optionsView = ad.adChoiceView;
        builder.icon = [[MANativeAdImage alloc] initWithURL: [NSURL URLWithString:ad.iconImageURL]];
        builder.mediaView = ad.mediaView;
    }];
    maxNativeAd.native = self.nativeAd;
    [self.delegate didLoadAdForNativeAd:maxNativeAd withExtraInfo:nil];
}

- (void)CTNativeAdDidShow:(nonnull CTNativeAd *)ad { 
    [self.delegate didDisplayNativeAdWithExtraInfo:nil];
}

- (void)CTNativeAdLoadFail:(nonnull CTNativeAd *)ad withError:(nonnull NSError *)error { 
    [self.delegate didFailToLoadNativeAdWithError:[MAAdapterError errorWithNSError:error]];
}

- (void)CTNativeAdShowFail:(nonnull CTNativeAd *)ad withError:(nonnull NSError *)error {
    
}

- (void)CTNativeAdDidClick:(nonnull CTNativeAd *)ad {
    [self.delegate didClickNativeAd];
}

@end
