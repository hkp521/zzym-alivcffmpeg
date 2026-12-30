// Location spoof hooks rewritten from installer 0x2b220.
// Original targets: -[HBMarkerModel setLightPointStr:] (0x2b438, parses
// "lat,lng,trafficState") and -[CLLocationManager location] (0x2b724, returns a
// new CLLocation with the spoofed coordinate while preserving altitude/course/date).
#import "include/HDLocationHook.h"
#import "include/HDAutoGrabEngine.h"
#import <CoreLocation/CoreLocation.h>
#import <objc/runtime.h>

static IMP gOrigSetLightPointStr = NULL;
static IMP gOrigLocation = NULL;
static IMP gOrigSetDelegate = NULL;
static BOOL gHasFake = NO;
static double gFakeLat = 0.0, gFakeLng = 0.0;
static NSMutableSet *gSwizzledDelegateClasses = nil;
static NSMutableDictionary *gOrigDidUpdateMap = nil;

@implementation HDLocationHook

+ (void)setFakeCoordinateLat:(double)lat lng:(double)lng {
    gFakeLat = lat; gFakeLng = lng; gHasFake = (lat != 0.0 || lng != 0.0);
    if (lat != 0.0 && lng != 0.0) [HDAutoGrabEngine updateLiveCoordinateLat:lat lng:lng];
    [[NSUserDefaults standardUserDefaults] setDouble:lat forKey:@"hd_fake_lat"];
    [[NSUserDefaults standardUserDefaults] setDouble:lng forKey:@"hd_fake_lng"];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

+ (BOOL)hasFakeLocation {
    if (gHasFake) return YES;
    NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];
    return [ud objectForKey:@"hd_fake_lat"] != nil && [ud objectForKey:@"hd_fake_lng"] != nil;
}

static void HDSetLightPointStr(id self, SEL _cmd, id value) {
    if ([value isKindOfClass:[NSString class]]) {
        NSArray<NSString *> *parts = [(NSString *)value componentsSeparatedByString:@","];
        if (parts.count >= 2) {
            double lat = [parts[0] doubleValue], lng = [parts[1] doubleValue];
            if (lat != 0.0 || lng != 0.0) {
                [HDLocationHook setFakeCoordinateLat:lat lng:lng];
                [HDAutoGrabEngine updateLiveCoordinateLat:lat lng:lng];
            }
        }
    }
    if (gOrigSetLightPointStr) ((void (*)(id, SEL, id))gOrigSetLightPointStr)(self, _cmd, value);
    (void)self;
}

static CLLocation *HDFakeLocationFrom(CLLocation *orig) {
    BOOL has = gHasFake;
    double lat = gFakeLat, lng = gFakeLng;
    if (!has) {
        NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];
        if ([ud objectForKey:@"hd_fake_lat"] && [ud objectForKey:@"hd_fake_lng"]) {
            lat = [ud doubleForKey:@"hd_fake_lat"]; lng = [ud doubleForKey:@"hd_fake_lng"]; has = (lat != 0.0 || lng != 0.0);
        }
    }
    if (!has) return orig;
    CLLocationCoordinate2D coord = CLLocationCoordinate2DMake(lat, lng);
    if (orig) {
        return [[CLLocation alloc] initWithCoordinate:coord
                                             altitude:orig.altitude
                                   horizontalAccuracy:orig.horizontalAccuracy
                                     verticalAccuracy:orig.verticalAccuracy
                                               course:orig.course
                                                speed:orig.speed
                                            timestamp:orig.timestamp ?: [NSDate date]];
    }
    return [[CLLocation alloc] initWithLatitude:lat longitude:lng];
}

static CLLocation *HDLocationGetter(id self, SEL _cmd) {
    CLLocation *orig = gOrigLocation ? ((CLLocation *(*)(id, SEL))gOrigLocation)(self, _cmd) : nil;
    return HDFakeLocationFrom(orig);
}

static void HDDidUpdateLocations(id self, SEL _cmd, CLLocationManager *manager, NSArray<CLLocation *> *locations) {
    NSArray *out = locations;
    if ([[HDLocationHook class] hasFakeLocation] && [locations isKindOfClass:[NSArray class]] && locations.count) {
        NSMutableArray *replaced = [NSMutableArray arrayWithCapacity:locations.count];
        for (id l in locations) {
            if ([l isKindOfClass:[CLLocation class]]) [replaced addObject:HDFakeLocationFrom((CLLocation *)l)];
            else [replaced addObject:l];
        }
        out = replaced;
    }
    NSString *key = NSStringFromClass(object_getClass(self));
    NSValue *v = gOrigDidUpdateMap[key];
    if (v) ((void (*)(id, SEL, id, id))v.pointerValue)(self, _cmd, manager, out);
}

static void HDSetDelegate(id self, SEL _cmd, id delegate) {
    if (gOrigSetDelegate) ((void (*)(id, SEL, id))gOrigSetDelegate)(self, _cmd, delegate);
    if (!delegate) return;
    Class cls = object_getClass(delegate);
    NSString *key = NSStringFromClass(cls);
    if ([gSwizzledDelegateClasses containsObject:key]) return;
    Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"locationManager:didUpdateLocations:"));
    if (m) {
        IMP orig = method_setImplementation(m, (IMP)HDDidUpdateLocations);
        gOrigDidUpdateMap[key] = [NSValue valueWithPointer:orig];
        [gSwizzledDelegateClasses addObject:key];
        NSLog(@"[HDLocation] swizzled delegate %@ locationManager:didUpdateLocations:", key);
    }
}

+ (void)installHooks {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        gSwizzledDelegateClasses = [NSMutableSet set];
        gOrigDidUpdateMap = [NSMutableDictionary dictionary];
        Class marker = NSClassFromString(@"HBMarkerModel");
        if (marker) {
            Method m = class_getInstanceMethod(marker, NSSelectorFromString(@"setLightPointStr:"));
            if (m) {
                gOrigSetLightPointStr = method_setImplementation(m, (IMP)HDSetLightPointStr);
                NSLog(@"[HDLocation] hooked -[HBMarkerModel setLightPointStr:]");
            }
        }
        Class lm = NSClassFromString(@"CLLocationManager");
        if (lm) {
            Method m = class_getInstanceMethod(lm, NSSelectorFromString(@"location"));
            if (m) {
                gOrigLocation = method_setImplementation(m, (IMP)HDLocationGetter);
                NSLog(@"[HDLocation] hooked -[CLLocationManager location]");
            }
            Method dm = class_getInstanceMethod(lm, NSSelectorFromString(@"setDelegate:"));
            if (dm) {
                gOrigSetDelegate = method_setImplementation(dm, (IMP)HDSetDelegate);
                NSLog(@"[HDLocation] hooked -[CLLocationManager setDelegate:]");
            }
        }
    });
}
@end
