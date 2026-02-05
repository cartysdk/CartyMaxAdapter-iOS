
#import <Foundation/Foundation.h>
#import <AppLovinSDK/AppLovinSDK.h>

NS_ASSUME_NONNULL_BEGIN

@interface CartyMaxBanner : NSObject

- (void)loadWithParameters:(nonnull id<MAAdapterResponseParameters>)parameters adFormat:(MAAdFormat *)adFormat andNotify:(nonnull id<MAAdViewAdapterDelegate>)delegate;
@end

NS_ASSUME_NONNULL_END
