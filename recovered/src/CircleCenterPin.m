// 0x23f64..0x23f80: synthesized MKAnnotation pin.
#import "include/CircleCenterPin.h"
#import <MapKit/MapKit.h>

@implementation CircleCenterPin
@synthesize coordinate = _coordinate;
@synthesize index = _index;
- (CLLocationCoordinate2D)coordinate { return _coordinate; }
- (void)setCoordinate:(CLLocationCoordinate2D)coordinate { _coordinate = coordinate; }
- (long long)index { return _index; }
- (void)setIndex:(long long)index { _index = index; }
@end
