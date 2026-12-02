#import <UIKit/UIKit.h>
static NSCache *cache;
%hook UIImage
+ (UIImage *)imageNamed:(NSString *)name inBundle:(NSBundle *)bundle compatibleWithTraitCollection:(UITraitCollection *)traits {
    // Restrict to explicit main-bundle, explicit traits, main thread.
    if (![NSThread isMainThread] || !name.length || bundle != NSBundle.mainBundle || !traits || NSProcessInfo.processInfo.thermalState >= NSProcessInfoThermalStateSerious) return %orig;
    NSArray *key = @[[name copy], traits];
    UIImage *hit = [cache objectForKey:key];
    if (hit) return hit;
    UIImage *result = %orig;
    // Avoid animated, symbol, or large assets.
    if (result && !result.images && !result.isSymbolImage && result.CGImage) {
        size_t h = CGImageGetHeight(result.CGImage), b = CGImageGetBytesPerRow(result.CGImage);
        if (h && b && b <= 262144 / h) [cache setObject:result forKey:key cost:b*h];
    }
    return result;
}
%end
%ctor {
    if (![[NSUserDefaults standardUserDefaults] boolForKey:@"TurboCOREEnabled"]) return;
    cache = [NSCache new];
    cache.countLimit = 64;
    cache.totalCostLimit = 2*1024*1024;
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidReceiveMemoryWarningNotification object:nil queue:nil usingBlock:^(NSNotification *note){ [cache removeAllObjects]; }];
    %init;
}
