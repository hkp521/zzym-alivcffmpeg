// Full rewrite of CircleMapVC from the recovered 19-method interface.
// Long-press adds a grab/fetch radius circle; +/- resizes, × deletes, 保存 persists
// to the active scheme's "circles" / "fetch_circles" array.
#import "include/CircleMapVC.h"
#import "include/TargetCircle.h"
#import "include/CircleCenterPin.h"
#import "include/ConfigHandler.h"

@interface CircleMapVC () {
    NSMutableArray *_mapCircles;
    NSMutableArray *_tempCircles;
    NSMutableArray *_annotations;
    NSMutableArray *_plusButtons;
    NSMutableArray *_minusButtons;
    NSMutableArray *_deleteButtons;
    MKMapView *_mapView;
}
@end

@implementation CircleMapVC

- (long long)circleType { return _circleType; }
- (void)setCircleType:(long long)circleType { _circleType = circleType; }

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    self.title = (self.circleType == 0) ? @"抢单圈" : @"取货圈";
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:@"保存" style:UIBarButtonItemStyleDone target:self action:@selector(onSave)];
    self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:@"清空" style:UIBarButtonItemStylePlain target:self action:@selector(onClear)];

    _mapCircles = [NSMutableArray array];
    _tempCircles = [NSMutableArray array];
    _annotations = [NSMutableArray array];
    _plusButtons = [NSMutableArray array];
    _minusButtons = [NSMutableArray array];
    _deleteButtons = [NSMutableArray array];

    _mapView = [[MKMapView alloc] initWithFrame:self.view.bounds];
    _mapView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    _mapView.delegate = self;
    _mapView.showsUserLocation = YES;
    [self.view addSubview:_mapView];

    UILongPressGestureRecognizer *press = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(onTap:)];
    press.minimumPressDuration = 0.4;
    [_mapView addGestureRecognizer:press];

    [self loadExistingCircles];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    (void)animated;
}

- (void)loadExistingCircles {
    NSString *key = (self.circleType == 0) ? @"circles" : @"fetch_circles";
    NSArray *arr = [ConfigHandler currentConfig][key];
    if ([arr isKindOfClass:[NSArray class]]) {
        for (NSDictionary *d in arr) {
            if (![d isKindOfClass:[NSDictionary class]]) continue;
            TargetCircle *c = [[TargetCircle alloc] init];
            c.center = CLLocationCoordinate2DMake([d[@"lat"] doubleValue], [d[@"lng"] doubleValue]);
            double r = [d[@"radius"] doubleValue];
            c.radius = (r > 0.0) ? r : 500.0;
            [_mapCircles addObject:c];
        }
    }
    [self rebuildMapVisuals];
}

- (void)rebuildMapVisuals {
    for (UIButton *b in _plusButtons) [b removeFromSuperview];
    for (UIButton *b in _minusButtons) [b removeFromSuperview];
    for (UIButton *b in _deleteButtons) [b removeFromSuperview];
    [_plusButtons removeAllObjects];
    [_minusButtons removeAllObjects];
    [_deleteButtons removeAllObjects];
    [_annotations removeAllObjects];
    [_mapView removeOverlays:[_mapView.overlays copy]];
    [_mapView removeAnnotations:[_mapView.annotations copy]];

    for (NSInteger i = 0; i < (NSInteger)_mapCircles.count; i++) {
        TargetCircle *c = _mapCircles[i];
        [_mapView addOverlay:c];
        CircleCenterPin *pin = [[CircleCenterPin alloc] init];
        pin.coordinate = c.center;
        pin.index = i;
        [_annotations addObject:pin];
        [_mapView addAnnotation:pin];
        [self addButtonsAtIndex:i];
    }
    [self updateButtonFrames];
}

- (void)addButtonsAtIndex:(long long)index {
    UIButton *plus = [UIButton buttonWithType:UIButtonTypeSystem];
    UIButton *minus = [UIButton buttonWithType:UIButtonTypeSystem];
    UIButton *del = [UIButton buttonWithType:UIButtonTypeSystem];
    for (UIButton *b in @[plus, minus, del]) {
        b.frame = CGRectMake(0, 0, 30, 30);
        b.layer.cornerRadius = 15.0;
        b.titleLabel.font = [UIFont systemFontOfSize:17.0 weight:UIFontWeightBold];
        [b setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [b addTarget:self action:@selector(onPlus:) forControlEvents:UIControlEventTouchUpInside];
        [self.view addSubview:b];
    }
    plus.tag = (NSInteger)index; minus.tag = (NSInteger)index; del.tag = (NSInteger)index;
    [plus setTitle:@"+" forState:UIControlStateNormal];
    [minus setTitle:@"-" forState:UIControlStateNormal];
    [del setTitle:@"×" forState:UIControlStateNormal];
    plus.backgroundColor = [UIColor systemBlueColor];
    minus.backgroundColor = [UIColor systemTealColor];
    del.backgroundColor = [UIColor systemRedColor];
    [minus removeTarget:self action:@selector(onPlus:) forControlEvents:UIControlEventTouchUpInside];
    [del removeTarget:self action:@selector(onPlus:) forControlEvents:UIControlEventTouchUpInside];
    [minus addTarget:self action:@selector(onMinus:) forControlEvents:UIControlEventTouchUpInside];
    [del addTarget:self action:@selector(onDeleteCircle:) forControlEvents:UIControlEventTouchUpInside];
    [_plusButtons addObject:plus];
    [_minusButtons addObject:minus];
    [_deleteButtons addObject:del];
}

- (void)onPlus:(UIButton *)sender {
    NSInteger idx = sender.tag;
    if (idx < 0 || idx >= (NSInteger)_mapCircles.count) return;
    TargetCircle *c = _mapCircles[idx];
    c.radius = MIN(5000.0, c.radius * 1.2);
    [self rebuildMapVisuals];
}

- (void)onMinus:(UIButton *)sender {
    NSInteger idx = sender.tag;
    if (idx < 0 || idx >= (NSInteger)_mapCircles.count) return;
    TargetCircle *c = _mapCircles[idx];
    c.radius = MAX(50.0, c.radius * 0.8);
    [self rebuildMapVisuals];
}

- (void)onDeleteCircle:(UIButton *)sender {
    NSInteger idx = sender.tag;
    if (idx < 0 || idx >= (NSInteger)_mapCircles.count) return;
    [_mapCircles removeObjectAtIndex:idx];
    [self rebuildMapVisuals];
}

- (void)refreshCircleAtIndex:(long long)index {
    if (index < 0 || index >= (long long)_mapCircles.count) return;
    [self rebuildMapVisuals];
}

- (void)onTap:(UILongPressGestureRecognizer *)gesture {
    if (gesture.state != UIGestureRecognizerStateBegan) return;
    CGPoint p = [gesture locationInView:_mapView];
    CLLocationCoordinate2D coord = [_mapView convertPoint:p toCoordinateFromView:_mapView];
    if (!CLLocationCoordinate2DIsValid(coord)) return;
    double r = [[ConfigHandler currentConfig][@"radius"] doubleValue];
    if (r <= 0.0) r = 500.0;
    TargetCircle *c = [[TargetCircle alloc] init];
    c.center = coord;
    c.radius = r;
    [_mapCircles addObject:c];
    [self rebuildMapVisuals];
}

- (void)updateButtonFrames {
    for (NSInteger i = 0; i < (NSInteger)_mapCircles.count; i++) {
        if (i >= (NSInteger)_plusButtons.count) break;
        TargetCircle *c = _mapCircles[i];
        CGPoint p = [_mapView convertCoordinate:c.center toPointToView:self.view];
        UIButton *plus = _plusButtons[i];
        UIButton *minus = _minusButtons[i];
        UIButton *del = _deleteButtons[i];
        minus.center = CGPointMake(p.x - 38.0, p.y - 20.0);
        plus.center  = CGPointMake(p.x + 38.0, p.y - 20.0);
        del.center   = CGPointMake(p.x, p.y - 54.0);
    }
}

- (void)mapView:(MKMapView *)mapView regionDidChangeAnimated:(BOOL)animated {
    (void)mapView; (void)animated;
    [self updateButtonFrames];
}

- (MKAnnotationView *)mapView:(MKMapView *)mapView viewForAnnotation:(id<MKAnnotation>)annotation {
    if (![annotation isKindOfClass:[CircleCenterPin class]]) return nil;
    MKPinAnnotationView *v = (MKPinAnnotationView *)[mapView dequeueReusableAnnotationViewWithIdentifier:@"pin"];
    if (!v) {
        v = [[MKPinAnnotationView alloc] initWithAnnotation:annotation reuseIdentifier:@"pin"];
        v.canShowCallout = YES;
        v.draggable = YES;
        v.pinTintColor = [UIColor systemRedColor];
    } else {
        v.annotation = annotation;
    }
    return v;
}

- (MKOverlayRenderer *)mapView:(MKMapView *)mapView rendererForOverlay:(id<MKOverlay>)overlay {
    (void)mapView;
    MKCircleRenderer *r = [[MKCircleRenderer alloc] initWithCircle:(MKCircle *)overlay];
    UIColor *tint = (self.circleType == 0) ? [UIColor systemBlueColor] : [UIColor systemOrangeColor];
    r.fillColor = [tint colorWithAlphaComponent:0.15];
    r.strokeColor = tint;
    r.lineWidth = 2.0;
    return r;
}

- (void)onClear {
    [_mapCircles removeAllObjects];
    [_tempCircles removeAllObjects];
    [self rebuildMapVisuals];
    [self showHint:@"已清空"];
}

- (void)onSave {
    NSMutableArray *arr = [NSMutableArray array];
    for (TargetCircle *c in _mapCircles) {
        [arr addObject:@{ @"lat": @(c.center.latitude),
                          @"lng": @(c.center.longitude),
                          @"radius": @(c.radius) }];
    }
    NSString *key = (self.circleType == 0) ? @"circles" : @"fetch_circles";
    [ConfigHandler updateConfigValue:arr forKey:key];
    [ConfigHandler showHint:@"圆圈配置已保存"];
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (void)showHint:(NSString *)text {
    [ConfigHandler showHint:text];
}

- (void).cxx_destruct {
    _mapCircles = nil;
    _tempCircles = nil;
    _annotations = nil;
    _plusButtons = nil;
    _minusButtons = nil;
    _deleteButtons = nil;
    _mapView = nil;
}
@end
