#import <UIKit/UIKit.h>
#import <MapKit/MapKit.h>

@interface CircleMapVC : UIViewController <MKMapViewDelegate>
@property (nonatomic, assign) long long circleType;
- (void)viewDidLoad;
- (void)viewWillDisappear:(BOOL)animated;
- (void)onTap:(UILongPressGestureRecognizer *)gesture;
- (void)addButtonsAtIndex:(long long)index;
- (void)onPlus:(UIButton *)sender;
- (void)onMinus:(UIButton *)sender;
- (void)onDeleteCircle:(UIButton *)sender;
- (void)refreshCircleAtIndex:(long long)index;
- (void)updateButtonFrames;
- (void)mapView:(MKMapView *)mapView regionDidChangeAnimated:(BOOL)animated;
- (MKAnnotationView *)mapView:(MKMapView *)mapView viewForAnnotation:(id<MKAnnotation>)annotation;
- (MKOverlayRenderer *)mapView:(MKMapView *)mapView rendererForOverlay:(id<MKOverlay>)overlay;
- (void)onClear;
- (void)onSave;
- (void)loadExistingCircles;
- (void)showHint:(NSString *)text;
@end
