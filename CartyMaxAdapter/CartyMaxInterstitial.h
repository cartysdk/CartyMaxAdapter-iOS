
#import <Foundation/Foundation.h>
#import <AppLovinSDK/AppLovinSDK.h>

NS_ASSUME_NONNULL_BEGIN

@interface CartyMaxInterstitial : NSObject

- (void)loadWithParameters:(nonnull id<MAAdapterResponseParameters>)parameters andNotify:(nonnull id<MAInterstitialAdapterDelegate>)delegate;
- (void)showWithViewController:(UIViewController *)viewController;
@end

NS_ASSUME_NONNULL_END
