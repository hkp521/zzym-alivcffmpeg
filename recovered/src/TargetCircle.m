// 0x4444..0x4460: synthesized MKCircle subclass storage.
#import "include/TargetCircle.h"
#import <MapKit/MapKit.h>

@implementation TargetCircle
@synthesize center = _center;
@synthesize radius = _radius;
- (CLLocationCoordinate2D)center { return _center; }
- (void)setCenter:(CLLocationCoordinate2D)center { _center = center; }
- (double)radius { return _radius; }
- (void)setRadius:(double)radius { _radius = radius; }
@end
