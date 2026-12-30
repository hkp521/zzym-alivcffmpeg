# 「更多 → 自动顺路」源码集成说明

本次修改直接落在 `rebuild/` 源码工程中，编译后会生成一个包含全部功能的 `alivcffmpeg.dylib`，不需要再注入第二个 dylib。

## 修改/新增文件

- 新增 `rebuild/include/HDAutoRoute.h`、`rebuild/src/HDAutoRoute.m`
  - 独立持久化：`autoRoute_percent`、`autoRoute_allowEmptyFirst`、`autoRoute_strictMissing`、`autoRoute_inTransit_v1` 等独立 key，不碰原方案 `dd_sever_chach.dat` 与 `kCurrentSchemeIndexKey`。
  - 默认 `percent=0` 关闭；0% 直接 `gateOrder` 返回 YES，完全走原版抢单行为。
  - 4 维顺路评分（取餐顺路 30、送餐同向夹角 30、绕路增量 25、终点贴近 15）+ 同店保底 92 / 纯反向封顶 30 / 时限紧张封顶 20。
  - 三态：P=0 短路；空载按 `allowEmptyFirst` 放行/拦截；有在途单按分数与 `percent` 门槛放行。
  - 在途缓存 `noteGrabAttempt:` 记录已发出的候选单起终点/时限；支持 `setTransitRulesActiveCsv:terminalCsv:pickedCsv:` 与默认关闭的内存调试覆盖 `setInTransitOverride:`（不落盘）。
- 新增 `rebuild/include/HDMoreViewController.h`、`rebuild/src/HDMoreViewController.m`
  - 「更多设置」页：0–100% 滑块（5 步进）、4 个快捷挡位（0/40/65/85）、空载放行首单/缺坐标不盲抢开关、跳过统计与最近原因、重置为关闭、完成/帮助按钮。
- 修改 `rebuild/src/FloatWindowHelper.m`、`rebuild/include/FloatWindowHelper.h`
  - 在原悬浮窗主条齿轮按钮左侧新增青蓝色「更多」按钮，点击打开 `HDMoreViewController`。
- 修改 `rebuild/src/HDAutoGrabEngine.m`、`rebuild/include/HDAutoGrabEngine.h`
  - 在 `evaluateOrder:config:` 原版全部过滤返回 `pass=YES` 之后，接入 `-[HDAutoRoute gateOrder:]`；包括「帮抢」在内的订单也统一先过原版筛选与顺路门槛。
  - `triggerGrabForOrder:` 记录在途缓存。
  - 新增 `+getLiveCoordinateLat:lng:` 供顺路评分读取实时坐标。
- 修改 `rebuild/Tweak.xm`：初始化 `[HDAutoRoute shared]`。
- 新增 `.github/workflows/build.yml`：GitHub Actions macOS runner 安装 Theos 后编译 `rebuild/` 并上传 deb/dylib。

## 编译

在 macOS + Xcode + Theos 环境：

```bash
export THEOS=~/theos
cd rebuild
make clean package
```

或把本目录推送到 GitHub，运行 `Build alivcffmpeg tweak (Theos)` 工作流，下载 artifact 中的 deb 与 dylib。

## 注意

当前 Windows 环境无 iOS SDK/Theos，只能做静态检查，不能本地编译验证；如首次 Actions 编译报头文件/API 错误，按日志微调即可。
