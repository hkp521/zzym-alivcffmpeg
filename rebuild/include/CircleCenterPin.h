#import <MapKit/MapKit.h>

@interface CircleCenterPin : NSObject <MKAnnotation>
@property (nonatomic, assign) CLLocationCoordinate2D coordinate;
@property (nonatomic, assign) long long index;
@end
