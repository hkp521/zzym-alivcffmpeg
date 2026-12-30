# 一致性审计清单（第二轮修复，对照上传 1.1-fixed.deb）

基线：`1.1-fixed.deb` 内 `alivcffmpeg.dylib`（2,985,168 bytes）SHA-256
`8c1d9b320c9805d6cd805d3ff0cb903a016661361342268f1b3dc772c55bbaf1`。

## 1. 0x425f4：不是“评分函数”，而是订单归一化 + 标签 + 过滤 + 调度

逐指令核对（0x425f4 长 0x5460，5400 条指令）后确认：原版没有连续评分/权重排名；
它构造 `evalOrder`、标签集合、`pass/fail_reason`，通过后调度 0x48634 / 0x48b40。
本轮已按真实数据流重写 `HDAutoGrabEngine.m`：

- 收入：`total_worth > 0 ? total_worth : sub_worth`，写入 `income`(%.2f)、`sub_worth`、
  `transfer_price`、`worth_cents = round(income*100)`、`is_transfer = (on_transfer == 1)`。
- `pick_site` / `delivery_site`：`shop_lat/shop_lng/shop/merchant_floor`、`to_lat/to_lng/to_addr`。
- `merchant_customer_distance`：`to_dist_raw`，>0 时 `to_dist = raw/1000` (%.2f)，否则 `to_dist="未知"`。
- `dynamic_properties.orders_property_map[tracking_id]`：剩余分钟、`delivery_time="剩%ld分钟"`、
  `appoint_flag`、`push_count`、`predict_delivery_at`、`predict_ts`、`signature`、`knight_to_merchant_distance`。
- `fetch_distance`：优先取 `knight_to_merchant_distance`，否则用实时坐标与 `to_lat/to_lng` 做 Haversine；
  `from_dist = fetch_distance/1000`，无距离为 `"未知"`。
- 标签：`tags` 字典 5 个数组的 `text`、`combine_important_order_tags`、`combine_subsidy_tags`、
  `extra_tags`、`capability_tags`、`subsidy_tags`；`合单`、`转单`、`就近`、`预`、`top<flag>`；
  `broadcast_type`（`ASSIGN_NEW_ORDER` 时按 `on_transfer/transfer_stage/transfer_expire_at` 写 `转单/指派`）。
- `cardSlots[].items[]`：`service_tag/data` 命中 `1对1急送`/`1v1` 时 `is_fast_1v1=YES`。
- `order_items` → `"name xquantity"`、`remark_info.remark`、`remark` 含“帮买”追加标签。
- `is_combine`、`shipping`、`assign_at`、`final_at`、`transfer_expire_at`、`sp_usage_map`、
  `is_merge`、`groupOrderIds` 均写入归一化字典。

过滤顺序与失败原因按 0x4524c..0x468e4 还原：

| 顺序 | 条件 | fail_reason |
|---|---|---|
| 1 | `kConfigNoBookedOrder && is_booked` | 不抢预定单 |
| 2 | `kConfigNoFastDeliver && is_fast_1v1` | 不抢1对1急送 |
| 3 | 帮抢模式且标签含“帮买/帮抢” | 直接通过（0x453cc） |
| 4 | 排除“转单”且 `is_transfer` | 转单订单 |
| 5 | 标签命中 `kFilterExcludeTags` | 排除标签 |
| 6 | `kConfigNoCombine && is_combine` | 不抢合单 |
| 7 | `kFilterMinIncome > 0 && income < min` | 收入过低 |
| 8 | `kFilterMinTimeMinute >= 1 && minutes < min` | 时间不足 |
| 9 | `kFilterMaxFetchDistance > 0` | 取货过远 / 不在取货圈 / 订单无取货距离 |
| 10 | `kFilterMaxDeliveryDistance > 0 && to_dist > max` | 送货过远 |
| 11 | `kFilterShopWhitelist` 非空且不命中 | 商家不在白名单 |
| 12 | `kFilterShopBlacklist` 命中 | 商家黑名单 |
| 13 | `kFilterAddrBlacklist` 命中 | 收货黑名单 |
| 14 | `kFilterRequireTags` 非空且无任一命中 | 缺少必抢标签 |
| 15 | `kFilterItemKeywords` 非空且不命中 items | 商品不匹配 |
| 16 | `kFilterRequireRemark` 非空 | 无备注(必抢备注未命中) / 备注不匹配 |
| 17 | `kFilterExcludeRemark` 命中 | 不抢备注 |
| 18 | `kFilterAddrWhitelist` 非空且不命中 | 收货不在白名单 |
| 19 | `kFilterAddrBlacklist` 为空时检查收货圈 `fetch_circles` | 不在收货圈 |

**修正**：上一版把 `kFilterRequireTags` 当成“全部标签都必须命中”，原版 0x4d66c 是任一命中；
上一版把“帮抢”当普通放行开关，原版是命中“帮买/帮抢”后直接跳过后续过滤。
**剩余**：0x13bc4/0x13e2c/0x13f68 的加密配置视图由 `ConfigHandler.currentConfig` 等价替代；
0x4c630 的文本清洗仅做 trim；0x4d2a8 列表解析按数组/逗号串兼容实现，仍需真机样本校准。

## 2. 0x48c68：按反汇编逐字段恢复

本轮已替换上一版的“结构近似构造”：

- 读取 `order_id`/`signature`，`predict_ts` 缺失或 ≤0 时用当前秒；`worth_cents` ≤0 时用 0。
- 服务器上下文 `[0x2d0610]` 由 0x543a4 捕获：当路径含 ` degrade`/` flowcontrol` 且
  `degrade_property` 非空字典时保存；路径含 `grab_center_orders`/`not_work_orders` 时遍历
  `grabbing_orders` 并对有 `tracking_id` 的订单调用 0x425f4。0x2a688 在 `setCompletion:`
  包装块内调用 0x543a4，本轮 `HDAutoGrabEngine` 已实现等价包装 hook。
- `extraMap = @{@"tag_version": @0}`（字面量字典 0xac648 解码所得）。
- `knightTimeInfo = @{@"knightTime": @"extraInfo"}`、`predict_delivery_at = @"extraInfo"`
  （原版此处确实传入 `extraInfo` 字符串 token，而不是动态值；保留为反汇编原状）。
- `assign_order_info = @[@First五字段字典@]`，含 `extraMap/knightTimeInfo/predict_delivery_at/signature/tracking_id`。
- 顶部多字段 `inner`：`amount`、`assign_order_info`、`confirm_assigned=@0`、
  `degrade_property`（原版生成的服务器上下文副本）、`latitude`/`longitude`（`%.14f`）、`source=@0`、
  `tracking_ids`、`tt_request_id`。
- 坐标：实时坐标 (`0x2d1738/0x2d1740`) 全为 0 时用内置默认值
  `lat=23.125873353785714, lng=113.26664403778554`。
- `tt_request_id = "lpd_cs.delivery_query^^<32位大写随机HEX>|<time(NULL)>"`。
- `signature.length > 0` 时写 `inner[signature] = @2`。
- `topOrderType` 映射：`order_id -> @2`；若 `sp_usage_map` 是字典，所有 NSNumber key -> `@2`；
  `inner[@"extraInfo"] = @{@"topOrderType": map}`；`process_info = @[]`；`sp_usage_map` 原样回写。
- `degrade_property` 生成：`college_rider`、`disable_rider`、`id`（缺省 `""`）、`version`（缺省 `"1.0"`）、
  `extraInfo={agreeToInsure(bool), maxOrderNum=max(1,int), shippingMode=max(1,int)}`。
- 外层 `request/params` 保持。

**剩余**：服务器上下文实际字段值只能真机响应验证；默认坐标、24 字符 id 截断日志等运行时细节未验证。

## 3. 许可窗：UIAlertController → 独立 UIWindow（0xcb8c / 0x14900）

`DDLicenseManager.m` 已改为自建 `UIWindow`（windowLevel = Alert+5，340×430 居中白底圆角），
包含原版可见文案：`南天门1109v7`、`双指长按显示`、`骑手ID: %@`/`获取中...`、
`默认模式` 分段控件、`激活后自动开启抢单筛选\n双指长按屏幕可调出悬浮窗`、
`请输入12位卡密`、`每日激活前先刷脸后激活，请先关闭激活界面。`、`激活`（蓝）、`解绑`（红）、
`❌ %@`、`请激活卡密后使用完整功能\n关闭窗口可继续使用App基础功能`，状态标签 tag=0x3ea。
`hideLicenseWindow` 改为隐藏并释放窗口；不再引用 `UIAlertController`。
**剩余**：逐像素 frame 只按 340×430 布局近似，原版 0xcb8c 的真实固定坐标需真机截图继续校准。

## 4. 初始化清理、完整性与安全 UI hook

- 新增 `HDMaintenance.m/h`：
  - 启动清理 `Caches/dd_task_cache.dat`、`KSCrashReports`、`Documents/JDCrash`、`tmp/nd.log`、`ntm_build_key`；
  - `HDVerifyRuntimeIntegrity()` 检查 dyld 主镜像、扫描 frida/cycript/FakeTools 等注入库、按允许列表 dlopen 伴随库；
  - 由 `Tweak.xm` 的 `%ctor` 调用。
- `HDSecurityHook.m` 扩展类表到 0x2da44 覆盖的 22 个类，布尔跳过检测方法、
  `verify*` 放行、安全 SDK 的 void setter 空实现，并保留日志计数。
- `HDLocationHook` 在伪造坐标/解析 `setLightPointStr:` 时同步到 `HDAutoGrabEngine` 的 0x48c68 实时坐标全局。

## 5. 仍需 macOS/Theos 真机验证

1. 当前仍是 Windows 静态修复，未调用 clang/Theos，未做 arm64 编译。
2. `HDMaintenance` 的清理路径与 `HDSecurityHook` selector 签名需在越狱 iOS 15+ 真机确认。
3. 0x425f4 的 0x4c630/0x4d2a8/0x4d66c/0x4ee44 等小辅助函数为行为等价重写，未逐指令翻译。
4. 0x48c68 的服务器上下文依赖网络 hook 在真机捕获 `degrade_property` 响应后回归。
5. 许可窗逐像素位置、地图/配置面板的精确 frame 未完成。
