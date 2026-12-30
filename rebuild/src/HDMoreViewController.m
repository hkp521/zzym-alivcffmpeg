#import "include/HDMoreViewController.h"
#import "include/HDAutoRoute.h"
#import <math.h>

@interface HDMoreViewController ()
@property (nonatomic, strong) UISlider *slider;
@property (nonatomic, strong) UILabel *subtitle;
@property (nonatomic, strong) UILabel *valueLabel;
@property (nonatomic, strong) UILabel *descLabel;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UISwitch *swA;
@property (nonatomic, strong) UISwitch *swB;
@property (nonatomic, strong) NSArray<UIButton *> *presetButtons;
@end

@implementation HDMoreViewController

- (UILabel *)label:(NSString *)text size:(CGFloat)size color:(UIColor *)color bold:(BOOL)bold {
    UILabel *l = [[UILabel alloc] init];
    l.text = text; l.textColor = color;
    l.font = bold ? [UIFont boldSystemFontOfSize:size] : [UIFont systemFontOfSize:size];
    l.numberOfLines = 0;
    return l;
}
- (UIButton *)button:(NSString *)title color:(UIColor *)color action:(SEL)action {
    UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
    [b setTitle:title forState:UIControlStateNormal];
    [b setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    b.titleLabel.font = [UIFont boldSystemFontOfSize:14.0];
    b.backgroundColor = color; b.layer.cornerRadius = 8.0;
    [b.heightAnchor constraintEqualToConstant:42.0].active = YES;
    [b addTarget:self action:action forControlEvents:UIControlEventTouchUpInside];
    return b;
}
- (UIStackView *)row:(NSString *)text control:(UIView *)control {
    UIStackView *row = [[UIStackView alloc] initWithArrangedSubviews:@[[self label:text size:14 color:[UIColor blackColor] bold:NO], control]];
    row.axis = UILayoutConstraintAxisHorizontal; row.alignment = UIStackViewAlignmentCenter; row.spacing = 8.0;
    return row;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"更多设置";
    self.view.backgroundColor = [UIColor whiteColor];
    self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"questionmark.circle.fill"] style:UIBarButtonItemStylePlain target:self action:@selector(helpTapped)];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"xmark.circle.fill"] style:UIBarButtonItemStylePlain target:self action:@selector(doneTapped)];
    self.navigationItem.leftBarButtonItem.tintColor = [UIColor darkGrayColor];
    self.navigationItem.rightBarButtonItem.tintColor = [UIColor darkGrayColor];

    UIScrollView *sv = [[UIScrollView alloc] init]; sv.translatesAutoresizingMaskIntoConstraints = NO; [self.view addSubview:sv];
    UIStackView *stack = [[UIStackView alloc] init]; stack.axis = UILayoutConstraintAxisVertical; stack.spacing = 12.0; stack.translatesAutoresizingMaskIntoConstraints = NO; [sv addSubview:stack];
    [NSLayoutConstraint activateConstraints:@[
        [sv.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor],
        [sv.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor], [sv.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor], [sv.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [stack.topAnchor constraintEqualToAnchor:sv.contentLayoutGuide.topAnchor constant:16.0],
        [stack.leadingAnchor constraintEqualToAnchor:sv.contentLayoutGuide.leadingAnchor constant:18.0],
        [stack.trailingAnchor constraintEqualToAnchor:sv.contentLayoutGuide.trailingAnchor constant:-18.0],
        [stack.bottomAnchor constraintEqualToAnchor:sv.contentLayoutGuide.bottomAnchor constant:-20.0],
        [stack.widthAnchor constraintEqualToAnchor:sv.frameLayoutGuide.widthAnchor constant:-36.0]
    ]];
    HDAutoRoute *ar = [HDAutoRoute shared];
    self.subtitle = [self label:@"" size:14 color:[UIColor systemRedColor] bold:YES];
    self.subtitle.textAlignment = NSTextAlignmentCenter; [stack addArrangedSubview:self.subtitle];

    self.slider = [[UISlider alloc] init];
    self.slider.minimumValue = 0; self.slider.maximumValue = 100; self.slider.value = (float)ar.percent;
    [self.slider addTarget:self action:@selector(sliderChanged:) forControlEvents:UIControlEventValueChanged];
    [self.slider.widthAnchor constraintEqualToConstant:180.0].active = YES;
    self.valueLabel = [self label:@"" size:14 color:[UIColor darkGrayColor] bold:NO];
    [self.valueLabel.widthAnchor constraintEqualToConstant:52.0].active = YES;
    UIStackView *sr = [[UIStackView alloc] initWithArrangedSubviews:@[[self label:@"自动顺路：" size:14 color:[UIColor blackColor] bold:NO], self.slider, self.valueLabel]];
    sr.axis = UILayoutConstraintAxisHorizontal; sr.alignment = UIStackViewAlignmentCenter; sr.spacing = 8.0;
    [stack addArrangedSubview:sr];
    self.descLabel = [self label:@"" size:12 color:[UIColor darkGrayColor] bold:NO]; self.descLabel.textAlignment = NSTextAlignmentCenter;
    [stack addArrangedSubview:self.descLabel];

    UIStackView *presets = [[UIStackView alloc] init]; presets.axis = UILayoutConstraintAxisHorizontal; presets.spacing = 6.0; presets.distribution = UIStackViewDistributionFillEqually;
    NSArray *titles = @[@"关闭 0%", @"宽松 40%", @"均衡 65%", @"严格 85%"];
    NSMutableArray *pb = [NSMutableArray array];
    for (NSInteger i = 0; i < 4; i++) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        [b setTitle:titles[i] forState:UIControlStateNormal]; b.tag = i;
        b.titleLabel.font = [UIFont boldSystemFontOfSize:12.0]; b.layer.cornerRadius = 8.0;
        [b.heightAnchor constraintEqualToConstant:34.0].active = YES;
        [b addTarget:self action:@selector(presetTapped:) forControlEvents:UIControlEventTouchUpInside];
        [presets addArrangedSubview:b]; [pb addObject:b];
    }
    self.presetButtons = pb; [stack addArrangedSubview:presets];

    self.swA = [[UISwitch alloc] init]; self.swA.on = ar.allowEmptyFirst; self.swA.tag = 1;
    [self.swA addTarget:self action:@selector(switchChanged:) forControlEvents:UIControlEventValueChanged];
    [stack addArrangedSubview:[self row:@"空载放行首单：" control:self.swA]];
    [stack addArrangedSubview:[self label:@"无在途单时跳过顺路拦截，按原筛选接第一单" size:11 color:[UIColor darkGrayColor] bold:NO]];
    self.swB = [[UISwitch alloc] init]; self.swB.on = ar.strictMissing; self.swB.tag = 2;
    [self.swB addTarget:self action:@selector(switchChanged:) forControlEvents:UIControlEventValueChanged];
    [stack addArrangedSubview:[self row:@"缺坐标不盲抢：" control:self.swB]];
    [stack addArrangedSubview:[self label:@"缺经纬度或定位过期时跳过，避免误抢" size:11 color:[UIColor darkGrayColor] bold:NO]];

    UIView *box = [[UIView alloc] init]; box.backgroundColor = [UIColor colorWithWhite:0.94 alpha:1.0]; box.layer.cornerRadius = 8.0;
    self.statusLabel = [self label:@"" size:12 color:[UIColor darkGrayColor] bold:NO];
    self.statusLabel.translatesAutoresizingMaskIntoConstraints = NO; [box addSubview:self.statusLabel];
    [box.heightAnchor constraintGreaterThanOrEqualToConstant:56.0].active = YES;
    [NSLayoutConstraint activateConstraints:@[
        [self.statusLabel.topAnchor constraintEqualToAnchor:box.topAnchor constant:8.0],
        [self.statusLabel.leadingAnchor constraintEqualToAnchor:box.leadingAnchor constant:10.0],
        [self.statusLabel.trailingAnchor constraintEqualToAnchor:box.trailingAnchor constant:-10.0],
        [self.statusLabel.bottomAnchor constraintEqualToAnchor:box.bottomAnchor constant:-8.0]
    ]];
    [stack addArrangedSubview:box];

    UIStackView *bottom = [[UIStackView alloc] init]; bottom.axis = UILayoutConstraintAxisHorizontal; bottom.spacing = 10.0; bottom.distribution = UIStackViewDistributionFillEqually;
    UIButton *reset = [self button:@"重置为关闭" color:[UIColor systemGrayColor] action:@selector(resetTapped)];
    UIButton *done = [self button:@"完成" color:[UIColor systemTealColor] action:@selector(doneTapped)];
    [bottom addArrangedSubview:reset]; [bottom addArrangedSubview:done]; [stack addArrangedSubview:bottom];
    [self refreshUI];
}
- (NSString *)tierLabel:(NSInteger)p {
    if (p <= 0) return @"已关闭";
    if (p <= 35) return @"宽松捡漏";
    if (p <= 65) return @"均衡顺路";
    if (p <= 85) return @"严格顺路";
    return @"极严孪生";
}
- (NSString *)tierDesc:(NSInteger)p {
    if (p <= 0) return @"已关闭，完全走原版抢单逻辑";
    if (p <= 35) return @"宽松捡漏 · 只拦纯反向，绕路 ≤ 1.5km";
    if (p <= 65) return @"均衡顺路 · 夹角 ≤ 60°，绕路 ≤ 1km";
    if (p <= 85) return @"严格顺路 · 夹角 ≤ 40°，绕路 ≤ 600m";
    return @"极严孪生 · 仅放行同店/近终点顺路单";
}
- (void)refreshUI {
    HDAutoRoute *ar = [HDAutoRoute shared]; NSInteger p = ar.percent;
    self.subtitle.text = p == 0 ? @"当前状态：已关闭" : [NSString stringWithFormat:@"自动顺路：%ld%% · %@", (long)p, [self tierLabel:p]];
    self.subtitle.textColor = p == 0 ? [UIColor grayColor] : [UIColor systemRedColor];
    self.slider.value = (float)p; self.valueLabel.text = [NSString stringWithFormat:@"%ld%%", (long)p];
    self.descLabel.text = [self tierDesc:p];
    self.swA.on = ar.allowEmptyFirst; self.swB.on = ar.strictMissing;
    self.statusLabel.text = [NSString stringWithFormat:@"本轮已跳过 %ld 单 ｜ 最近：%@", (long)ar.skippedCount, ar.lastReason];
    NSArray *vals = @[@0, @40, @65, @85];
    NSArray *colors = @[[UIColor systemGrayColor], [UIColor systemOrangeColor], [UIColor systemBlueColor], [UIColor systemTealColor]];
    for (NSInteger i = 0; i < self.presetButtons.count; i++) {
        UIButton *b = self.presetButtons[i]; BOOL on = (p == [vals[i] integerValue]);
        b.backgroundColor = on ? colors[i] : [UIColor colorWithWhite:0.92 alpha:1.0];
        [b setTitleColor:on ? [UIColor whiteColor] : [UIColor darkGrayColor] forState:UIControlStateNormal];
    }
}
- (void)sliderChanged:(UISlider *)s {
    NSInteger v = (NSInteger)lroundf(s.value / 5.0) * 5; if (v < 0) v = 0; if (v > 100) v = 100;
    [s setValue:(float)v animated:NO]; HDAutoRoute *ar = [HDAutoRoute shared]; ar.percent = v; [ar saveConfig]; [self refreshUI];
}
- (void)presetTapped:(UIButton *)b {
    NSArray *vals = @[@0, @40, @65, @85]; NSInteger i = b.tag; if (i < 0 || i >= 4) return;
    HDAutoRoute *ar = [HDAutoRoute shared]; ar.percent = [vals[i] integerValue]; [ar saveConfig]; [self refreshUI];
}
- (void)switchChanged:(UISwitch *)s {
    HDAutoRoute *ar = [HDAutoRoute shared];
    if (s.tag == 1) ar.allowEmptyFirst = s.on; else if (s.tag == 2) ar.strictMissing = s.on;
    [ar saveConfig]; [self refreshUI];
}
- (void)resetTapped {
    HDAutoRoute *ar = [HDAutoRoute shared]; ar.percent = 0; ar.allowEmptyFirst = YES; ar.strictMissing = YES; [ar resetStats]; [ar saveConfig]; [self refreshUI];
}
- (void)doneTapped { [[HDAutoRoute shared] saveConfig]; [self dismissViewControllerAnimated:YES completion:nil]; }
- (void)helpTapped {
    UIAlertController *a = [UIAlertController alertControllerWithTitle:@"自动顺路说明"
        message:@"0-100% 门槛：0%=关闭走原版；1-35% 宽松、36-65% 均衡、66-85% 严格、86-100% 极严孪生。\n4 维评分：取餐顺路 30、送餐同向夹角 30、总绕路增量 25、终点贴近 15；同店保底 92、纯反向上限 30、时限紧张上限 20。\n开启后所有订单（含宝贝/帮抢）都先过原版筛选与顺路门槛才允许抢单。"
        preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:@"知道了" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:a animated:YES completion:nil];
}
@end
