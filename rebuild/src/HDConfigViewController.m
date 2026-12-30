// Config page rewritten to match the recovered original builder (0x32648):
// white full-screen window, UIScrollView, orange section labels, black option labels,
// dark-gray hints, tags 0x258/0x25a/0x25b/0x25c switches, 0x1f4 limit field,
// 0x2bc speed slider, 0x2bd alpha slider; questionmark/xmark top icons;
// gray/teal/green/red buttons with white titles and rounded corners.
#import "include/HDConfigViewController.h"
#import "include/ConfigHandler.h"
#import "include/DDLicenseManager.h"

@interface HDConfigViewController ()
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIStackView *stackView;
@end

@implementation HDConfigViewController

- (UILabel *)label:(NSString *)text color:(UIColor *)color font:(UIFont *)font {
    UILabel *l = [[UILabel alloc] init];
    l.text = text; l.textColor = color; l.font = font;
    return l;
}
- (void)addRow:(NSString *)title control:(UIView *)control {
    UIStackView *row = [[UIStackView alloc] initWithArrangedSubviews:@[[self label:title color:[UIColor blackColor] font:[UIFont systemFontOfSize:15.0]], control]];
    row.axis = UILayoutConstraintAxisHorizontal;
    row.alignment = UIStackViewAlignmentCenter;
    row.spacing = 10.0;
    [self.stackView addArrangedSubview:row];
}
- (UISwitch *)mkSwitch:(BOOL)on tag:(NSInteger)tag action:(SEL)action {
    UISwitch *s = [[UISwitch alloc] init];
    s.on = on; s.tag = tag;
    [s addTarget:[ConfigHandler class] action:action forControlEvents:UIControlEventValueChanged];
    return s;
}
- (UIButton *)mkButton:(NSString *)title color:(UIColor *)color action:(SEL)action {
    UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
    [b setTitle:title forState:UIControlStateNormal];
    [b setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    b.titleLabel.font = [UIFont systemFontOfSize:16.0 weight:UIFontWeightMedium];
    b.backgroundColor = color;
    b.layer.cornerRadius = 8.0;
    [b.heightAnchor constraintEqualToConstant:44.0].active = YES;
    [b addTarget:self action:action forControlEvents:UIControlEventTouchUpInside];
    return b;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"config";
    self.view.backgroundColor = [UIColor whiteColor];
    self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"questionmark.circle.fill"] style:UIBarButtonItemStylePlain target:self action:@selector(helpTapped)];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"xmark.circle.fill"] style:UIBarButtonItemStylePlain target:self action:@selector(closeTapped)];
    self.navigationItem.leftBarButtonItem.tintColor = [UIColor darkGrayColor];
    self.navigationItem.rightBarButtonItem.tintColor = [UIColor darkGrayColor];

    self.scrollView = [[UIScrollView alloc] init];
    self.scrollView.translatesAutoresizingMaskIntoConstraints = NO;
    self.scrollView.scrollEnabled = YES;
    [self.view addSubview:self.scrollView];
    self.stackView = [[UIStackView alloc] init];
    self.stackView.axis = UILayoutConstraintAxisVertical;
    self.stackView.spacing = 14.0;
    self.stackView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.scrollView addSubview:self.stackView];
    [NSLayoutConstraint activateConstraints:@[
        [self.scrollView.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor],
        [self.scrollView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.scrollView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.scrollView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [self.stackView.topAnchor constraintEqualToAnchor:self.scrollView.contentLayoutGuide.topAnchor constant:16.0],
        [self.stackView.leadingAnchor constraintEqualToAnchor:self.scrollView.contentLayoutGuide.leadingAnchor constant:18.0],
        [self.stackView.trailingAnchor constraintEqualToAnchor:self.scrollView.contentLayoutGuide.trailingAnchor constant:-18.0],
        [self.stackView.bottomAnchor constraintEqualToAnchor:self.scrollView.contentLayoutGuide.bottomAnchor constant:-20.0],
        [self.stackView.widthAnchor constraintEqualToAnchor:self.scrollView.frameLayoutGuide.widthAnchor constant:-36.0]
    ]];
    [ConfigHandler setConfigRootView:self.view];
    NSDictionary *cfg = [ConfigHandler currentConfig];

    [self.stackView addArrangedSubview:[self label:@"基础设置" color:[UIColor systemOrangeColor] font:[UIFont systemFontOfSize:14.0]]];
    [self.stackView addArrangedSubview:[self label:@"过滤设置" color:[UIColor systemOrangeColor] font:[UIFont boldSystemFontOfSize:15.0]]];
    [self addRow:@"过滤预约单" control:[self mkSwitch:[cfg[@"kConfigNoBookedOrder"] boolValue] tag:0x258 action:@selector(onNoBookedSwitchChanged:)]];
    [self addRow:@"过滤快送单" control:[self mkSwitch:[cfg[@"kConfigNoFastDeliver"] boolValue] tag:0x25a action:@selector(onNoFastSwitchChanged:)]];
    [self addRow:@"不接合单" control:[self mkSwitch:[cfg[@"kConfigNoCombine"] boolValue] tag:0x25b action:@selector(onNoDispatchSwitchChanged:)]];
    [self addRow:@"帮抢模式" control:[self mkSwitch:[cfg[@"kConfigHelpGrab"] boolValue] tag:0x25c action:@selector(onHelpGrabSwitchChanged:)]];
    [self addRow:@"新设备模式" control:[self mkSwitch:[cfg[@"new_device"] boolValue] tag:0x259 action:@selector(onNewDeviceSwitchChanged:)]];
    [self addRow:@"提示音" control:[self mkSwitch:[cfg[@"sound"] boolValue] tag:0x25d action:@selector(onSoundSwitchChanged:)]];

    [self.stackView addArrangedSubview:[self label:@"抢单范围" color:[UIColor systemOrangeColor] font:[UIFont systemFontOfSize:14.0]]];
    UISlider *speed = [[UISlider alloc] init];
    speed.minimumValue = 0.0f; speed.maximumValue = 1.0f; speed.value = [cfg[@"speed"] floatValue]; speed.tag = 0x2bc;
    [speed addTarget:[ConfigHandler class] action:@selector(onSpeedSliderChanged:) forControlEvents:UIControlEventValueChanged];
    [speed.widthAnchor constraintEqualToConstant:170.0].active = YES;
    [self addRow:@"抢单速度" control:speed];
    UISlider *alpha = [[UISlider alloc] init];
    alpha.minimumValue = 0.3f; alpha.maximumValue = 1.0f; alpha.value = [cfg[@"alpha"] floatValue] > 0 ? [cfg[@"alpha"] floatValue] : 1.0f; alpha.tag = 0x2bd;
    [alpha addTarget:[ConfigHandler class] action:@selector(onAlphaSliderChanged:) forControlEvents:UIControlEventValueChanged];
    [alpha.widthAnchor constraintEqualToConstant:170.0].active = YES;
    [self addRow:@"悬浮窗透明度" control:alpha];
    UITextField *limit = [[UITextField alloc] init];
    limit.text = [NSString stringWithFormat:@"%ld", (long)[cfg[@"grab_limit"] integerValue]]; limit.tag = 0x1f4;
    limit.keyboardType = UIKeyboardTypeNumberPad; limit.borderStyle = UITextBorderStyleRoundedRect; limit.textAlignment = NSTextAlignmentCenter;
    [limit.widthAnchor constraintEqualToConstant:90.0].active = YES;
    [limit addTarget:[ConfigHandler class] action:@selector(onGrabLimitFieldChanged:) forControlEvents:UIControlEventEditingDidEnd];
    [self addRow:@"抢单限额" control:limit];
    [self.stackView addArrangedSubview:[self label:@"范围修改后请到地图画圈" color:[UIColor darkGrayColor] font:[UIFont systemFontOfSize:13.0]]];

    [self.stackView addArrangedSubview:[self mkButton:@"保存配置" color:[UIColor systemGreenColor] action:@selector(saveTapped)]];
    [self.stackView addArrangedSubview:[self mkButton:@"方案管理" color:[UIColor systemTealColor] action:@selector(schemesTapped)]];
    [self.stackView addArrangedSubview:[self mkButton:@"编辑抢单圈" color:[UIColor systemBlueColor] action:@selector(circleTapped)]];
    [self.stackView addArrangedSubview:[self mkButton:@"编辑取货圈" color:[UIColor systemBlueColor] action:@selector(fetchCircleTapped)]];
    [self.stackView addArrangedSubview:[self mkButton:@"关闭" color:[UIColor systemRedColor] action:@selector(closeTapped)]];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    if (!self.presentingViewController) [ConfigHandler setConfigRootView:nil];
}
- (void)helpTapped { [ConfigHandler openHelp]; }
- (void)saveTapped { [ConfigHandler saveConfig:self]; [self dismissViewControllerAnimated:YES completion:nil]; }
- (void)schemesTapped { [ConfigHandler showSchemeList:self]; }
- (void)circleTapped { [self dismissViewControllerAnimated:YES completion:^{ [ConfigHandler openCircleMap]; }]; }
- (void)fetchCircleTapped { [self dismissViewControllerAnimated:YES completion:^{ [ConfigHandler openFetchCircleMap]; }]; }
- (void)closeTapped { [self dismissViewControllerAnimated:YES completion:nil]; }
@end
