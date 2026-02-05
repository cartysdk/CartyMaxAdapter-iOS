//
//  CartyMaxNativeAd.m
//  CartyMax
//
//  Created by GZTD-03-01959 on 2026/1/23.
//

#import "CartyMaxNativeAd.h"

@implementation CartyMaxNativeAd

- (BOOL)prepareForInteractionClickableViews:(NSArray<UIView *> *)clickableViews withContainer:(UIView *)container
{
    [self.native registerContainer:container withClickableViews:clickableViews];
    return YES;
}
@end
