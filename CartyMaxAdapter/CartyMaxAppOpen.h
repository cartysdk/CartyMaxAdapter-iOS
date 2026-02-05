
#import <Foundation/Foundation.h>
#import <AppLovinSDK/AppLovinSDK.h>

NS_ASSUME_NONNULL_BEGIN

@interface CartyMaxAppOpen : NSObject

- (void)loadWithParameters:(nonnull id<MAAdapterResponseParameters>)parameters andNotify:(nonnull id<MAAppOpenAdapterDelegate>)delegate;
- (void)showWithViewController:(UIViewController *)viewController;

@end

NS_ASSUME_NONNULL_END
