# alivcffmpeg 1.1-fixed 源码恢复工程（第二轮修复）

在 macOS + Theos 上构建：

```bash
export THEOS=~/theos
make clean package
```

本轮修复内容（详见 `../recovered/AUDIT_DIFF.md`）：

- `HDAutoGrabEngine.m`：按 0x425f4 反汇编替换“简化过滤”，补齐订单归一化字段、标签构造、真实过滤顺序/失败原因；按 0x48c68 恢复 `extraMap`、`knightTimeInfo`、`assign_order_info`、`degrade_property`、`topOrderType`、`tt_request_id`、`process_info` 等防作弊字段；补 0x543a4 的响应上下文捕获 hook。
- `DDLicenseManager.m`：许可窗从 `UIAlertController` 改为独立自定义 `UIWindow`（0xcb8c 文案/控件 tag 0x3ea）。
- `HDMaintenance.m/h`：启动缓存清理、dyld 完整性检查、伴随 dylib 允许列表加载。
- `HDSecurityHook.m`：扩展到 0x2da44 的类/selector 集合，补齐验证放行和 setter 空实现。
- `HDLocationHook.m`：同步实时/伪造坐标给 0x48c68 载荷构造。

未完成/需真机：0x4c630、0x4d2a8、0x4d66c、0x4ee44 为行为等价重写；像素级 UI 布局、服务器 `degrade_property` 真机抓包、macOS clang/Theos 编译验证。
