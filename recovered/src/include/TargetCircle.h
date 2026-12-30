#import <MapKit/MapKit.h>

@interface TargetCircle : MKCircle
@property (nonatomic, assign) CLLocationCoordinate2D center;
@property (nonatomic, assign) double radius;
@end
