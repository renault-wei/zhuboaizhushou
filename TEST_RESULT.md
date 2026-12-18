TEST_RESULT
===========
status=FAIL
unit=PASS
integration=FAIL
commit=7c6e38d263fd470fbe18700e9294bf2eac6ba78e
branch=ci/keepalive-order-test

---- unit / widget test output ----
00:00 +0: loading /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_form_page_test.dart
00:00 +0: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_form_page_test.dart: 新建模式：标题为空 / 纯空白时保存按钮禁用，输入后可用
00:01 +1: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_form_page_test.dart: 新建模式：标题为空 / 纯空白时保存按钮禁用，输入后可用
00:01 +2: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_form_page_test.dart: 选择音色 / 话术：仅 ready 可选，选中后展示名称
00:01 +3: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_form_page_test.dart: 编辑模式：标题与音色 / 话术选择预填
00:01 +4: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_form_page_test.dart: 编辑模式：保存后自动就绪（克隆音色 + 话术）→ status ready 且不合成回填
00:02 +5: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_settings_page_test.dart: R23：读到设置 → 改频次与违禁词 → 保存
00:03 +6: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_settings_page_test.dart: R23：读到设置 → 改频次与违禁词 → 保存
00:03 +7: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_settings_page_test.dart: R23：读到设置 → 改频次与违禁词 → 保存
00:03 +8: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_settings_page_test.dart: R23：读到设置 → 改频次与违禁词 → 保存
00:03 +9: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_form_page_test.dart: 端到端：新建选火山预设音色 → 保存 → 列表摘要展示预设且 voiceId 为空
00:03 +10: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_form_page_test.dart: 端到端：新建选火山预设音色 → 保存 → 列表摘要展示预设且 voiceId 为空
00:04 +11: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_form_page_test.dart: 编辑模式：火山预设音色 + 无实景视频 → 保存后直接 ready 且不合成回填
00:04 +12: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_form_page_test.dart: 口播语速：默认 -10（接近真人主播），拖动滑块后随保存请求落库
00:04 +13: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/coupon_list_page_test.dart: 未绑定抖音号：展示引导去绑定的提示与按钮
00:04 +14: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/coupon_list_page_test.dart: 未绑定抖音号：展示引导去绑定的提示与按钮
00:05 +15: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/coupon_list_page_test.dart: 未绑定抖音号：展示引导去绑定的提示与按钮
00:05 +16: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/coupon_list_page_test.dart: 已绑定：渲染团购券名称、售价、折扣与已售数量
00:05 +17: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/coupon_list_page_test.dart: 列表接口失败：展示错误提示与重试按钮
00:05 +18: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/coupon_list_page_test.dart: 已绑定但无券：展示空态引导
00:05 +19: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recorder_controller_test.dart: 开始→暂停→恢复→完成：暂停不计时，恢复后继续累计
00:05 +20: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recorder_controller_test.dart: 重录本段：覆盖旧时长并复用同一文件名
00:05 +21: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recorder_controller_test.dart: 本段时长为 0 时完成本段不落盘
00:05 +22: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recorder_controller_test.dart: 波形采样：归一化并保留最近 N 个采样点
00:05 +23: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recorder_controller_test.dart: 页面销毁保存进度：录音中自动停止并落盘当前段
00:05 +24: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recorder_controller_test.dart: 从 shared_preferences 恢复上次进度（文件名+时长 JSON）
00:05 +25: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recorder_controller_test.dart: 麦克风权限被拒：提示错误且不启动录音
00:06 +26: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: fromJson：完整字段映射，含可空字段与时间字符串
00:06 +27: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: fromJson：可空字段 null / 空串归一为 null，aiBadgeShown 缺失默认 true
00:06 +28: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: fromJson：volcPresetId 带值映射，克隆 / 预设二选一互不污染
00:06 +29: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: fromJson：speechRate 带值映射，字段缺失归一为 null（服务端默认档兜底）
00:06 +30: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: status 解析：六个合法值 + 未知值兜底 failed
00:06 +31: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: 状态枚举中文标签齐全
00:06 +32: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: isEditable：仅 idle 草稿可编辑
00:06 +33: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: isLive / isFinished / isDeleteProtected 语义正确
00:06 +34: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: LiveEndSummary / LiveBilling：解析与结算文案 endLive 响应：live + billing 完整映射
00:06 +35: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: LiveEndSummary / LiveBilling：解析与结算文案 endLive 响应：billing 缺失（结算未启用 / 服务端降级）不报错
00:06 +36: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: LiveEndSummary / LiveBilling：解析与结算文案 LiveBilling.summaryText：不足 1 分钟不计费提示
00:06 +37: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: LiveEndSummary / LiveBilling：解析与结算文案 LiveBilling.summaryText：余额 + 免费时长抵扣分行展示
00:06 +38: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_model_test.dart: LiveEndSummary / LiveBilling：解析与结算文案 LiveBilling.summaryText：双耗尽缺额行展示、未命中抵扣不出现
00:06 +39: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/widget_test.dart: 登录页冒烟：获取验证码自动填码并登录成功进首页
00:08 +40: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/widget_test.dart: 登录页冒烟：获取验证码自动填码并登录成功进首页
00:08 +41: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: 发送测试弹幕：写入后端并出现在日志，AI 语音触发提示
00:08 +42: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: R61：进入直播就自动出声 —— 不需要任何设置（原「常开记忆」已移除）
00:08 +43: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: R61：一切正常时，界面不出现任何出声管理入口（开关/卡片都没有）
00:09 +44: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: 直播中 + 循环播报：AI 主播卡展示当前条 / 轮（M5）
00:09 +45: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: 直播中未绑定循环台本：AI 主播卡提示仅弹幕回复（M5）
00:09 +46: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: 直播中未绑定循环台本：AI 主播卡提示仅弹幕回复（M5）
00:09 +47: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: 直播中未绑定循环台本：AI 主播卡提示仅弹幕回复（M5）
00:09 +48: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: 直播中未绑定循环台本：AI 主播卡提示仅弹幕回复（M5）
00:09 +49: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: 直播中结束：结算弹层展示本场分钟抵扣，余额同步扣减（按分钟计费）
00:09 +50: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: 直播中热更循环台词：点选台本后换绑并在下一轮生效（M4）
00:09 +51: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_model_test.dart: Voice fromJson 解析完整字段
00:09 +52: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: 直播中热更话术：选「可开播」话术后换绑（新弹幕立即生效）
00:09 +53: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: 直播中热更话术：选「可开播」话术后换绑（新弹幕立即生效）
00:09 +54: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: 直播中热更话术：选「可开播」话术后换绑（新弹幕立即生效）
00:10 +55: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: 弹幕采集卡：贴分享链接起采集 → 监听中 → 可停止（R2 · D4.1）
00:10 +56: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: R50：场次被删后监控页给出出口，而不是永久卡死（实测踩到的现场）
00:10 +57: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_monitor_test.dart: R51：采集连着但长时间零事件 → 采集卡给出警示（实测踩到的「看着正常」）
00:10 +58: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/clone_voice_entry_test.dart: 录音入口：协议未签署 → 提示并跳转协议页
00:10 +59: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/clone_voice_entry_test.dart: 录音入口：协议未签署 → 提示并跳转协议页
00:10 +60: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/clone_voice_entry_test.dart: 录音入口：协议未签署 → 提示并跳转协议页
00:11 +61: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/clone_voice_entry_test.dart: 录音入口：协议未签署 → 提示并跳转协议页
00:11 +62: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/clone_voice_entry_test.dart: 录音入口：协议未签署 → 提示并跳转协议页
00:11 +63: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/clone_voice_entry_test.dart: 录音入口：协议未签署 → 提示并跳转协议页
00:11 +64: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/clone_voice_entry_test.dart: 录音入口：协议未签署 → 提示并跳转协议页
00:12 +65: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/clone_voice_entry_test.dart: 录音入口：协议未签署 → 提示并跳转协议页
00:12 +66: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/clone_voice_entry_test.dart: 录音入口：协议未签署 → 提示并跳转协议页
00:12 +67: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/clone_voice_entry_test.dart: 录音入口：协议未签署 → 提示并跳转协议页
00:12 +68: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/clone_voice_entry_test.dart: 录音入口：协议未签署 → 提示并跳转协议页
00:12 +69: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/clone_voice_entry_test.dart: 录音入口：协议已签署 → 进入录音页
00:12 +70: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recording_clone_trigger_test.dart: 录音全部完成 → 开始克隆 → 进入音色库看到克隆中
00:13 +71: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recording_clone_trigger_test.dart: 录音全部完成 → 开始克隆 → 进入音色库看到克隆中
00:13 +72: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recording_clone_trigger_test.dart: 录音全部完成 → 开始克隆 → 进入音色库看到克隆中
00:13 +73: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recording_clone_trigger_test.dart: 录音全部完成 → 开始克隆 → 进入音色库看到克隆中
00:13 +74: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recording_clone_trigger_test.dart: 录音全部完成 → 开始克隆 → 进入音色库看到克隆中
00:13 +75: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recording_clone_trigger_test.dart: 录音全部完成 → 开始克隆 → 进入音色库看到克隆中
00:14 +76: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recording_clone_trigger_test.dart: 未签署协议：创建被 403 拦截并引导去签署
00:14 +77: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/script_edit_page_test.dart: 加载详情：标题与正文预填，扫描通过提示展示
00:15 +78: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/script_edit_page_test.dart: 话术不存在：加载失败提示与重试按钮
00:15 +79: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/script_edit_page_test.dart: 内容清空后保存：提示不能为空且不调用保存
00:15 +80: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/atmosphere_page_test.dart: R25：五类都在，一键补齐后每类出现多条模板
00:15 +81: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/atmosphere_page_test.dart: R25：五类都在，一键补齐后每类出现多条模板
00:15 +82: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/atmosphere_page_test.dart: R25：五类都在，一键补齐后每类出现多条模板
00:16 +83: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/atmosphere_page_test.dart: R25：一类多条 —— 可单独启停、可新增、可删除
00:16 +84: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/atmosphere_page_test.dart: R25：一类多条 —— 可单独启停、可新增、可删除
00:16 +85: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/atmosphere_page_test.dart: R25：一类多条 —— 可单独启停、可新增、可删除
00:16 +86: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/atmosphere_page_test.dart: R25：一类多条 —— 可单独启停、可新增、可删除
00:16 +87: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/atmosphere_page_test.dart: R25：一类多条 —— 可单独启停、可新增、可删除
00:16 +88: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/atmosphere_page_test.dart: R25：可把某类改成「不插播」
00:17 +89: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_replies_test.dart: R24：没有回复时给出空态提示
00:18 +90: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/keep_alive_permission_wizard_test.dart: R65：向导从第 1 步开始，并展示系统里的中文路径
00:18 +91: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/keep_alive_permission_wizard_test.dart: R65：向导从第 1 步开始，并展示系统里的中文路径
00:18 +92: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/keep_alive_permission_wizard_test.dart: R65：未放行 → 按钮是「去开通知」；点了会拉起设置页
00:18 +93: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/keep_alive_permission_wizard_test.dart: R77：已放行的步骤直接跳过；补上之后就能推进到下一步
00:19 +94: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/keep_alive_permission_wizard_test.dart: R65/R77：自启动系统查不了 → 状态行如实说明；只剩它时向导就只有一步
00:19 +95: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/keep_alive_permission_wizard_test.dart: R65：「暂不设置」不阻断，直接关闭且不拉任何设置页
00:19 +96: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/keep_alive_permission_wizard_test.dart: R77：全绿时不再让用户白走 4 步 —— 一句话收场
00:19 +97: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/keep_alive_permission_wizard_test.dart: R77：走完向导会落盘记一笔（供下次跳过查不到的自启动）
00:19 +98: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/keep_alive_permission_wizard_test.dart: R77：预检挂住也要出弹窗（平台通道会挂起，绝不能点了没反应）
00:19 +99: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/keep_alive_permission_wizard_test.dart: R77：查不到的步骤若查询抛错，按「未知」处理（不误报成已放行）
00:19 +100: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/loop_script_library_page_test.dart: 台本库展示内置示例，套用直达新建编辑器预填，保存后生成独立新台本
00:20 +101: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/loop_script_library_page_test.dart: 台本库展示内置示例，套用直达新建编辑器预填，保存后生成独立新台本
00:20 +102: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/loop_script_library_page_test.dart: 台本库展示内置示例，套用直达新建编辑器预填，保存后生成独立新台本
00:20 +103: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/loop_script_library_page_test.dart: 台本库展示内置示例，套用直达新建编辑器预填，保存后生成独立新台本
00:20 +104: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/loop_script_library_page_test.dart: 台本库展示内置示例，套用直达新建编辑器预填，保存后生成独立新台本
00:21 +105: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/douyin_bind_page_test.dart: 绑定页冒烟：dev 自动填 mock 授权码，模拟授权成功 pop 回上一页
00:21 +106: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/douyin_bind_page_test.dart: 绑定页冒烟：dev 自动填 mock 授权码，模拟授权成功 pop 回上一页
00:21 +107: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/douyin_bind_page_test.dart: 绑定失败：非法授权码展示服务端错误文案，不 pop
00:22 +108: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/loop_segment_hint_test.dart: R19：编辑器展示「合成 N 段」，长话术不再被 200 字拦住
00:22 +109: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/loop_segment_hint_test.dart: R19：编辑器展示「合成 N 段」，长话术不再被 200 字拦住
00:22 +110: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/loop_segment_hint_test.dart: R19：编辑器展示「合成 N 段」，长话术不再被 200 字拦住
00:22 +111: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/loop_segment_hint_test.dart: R19：编辑器展示「合成 N 段」，长话术不再被 200 字拦住
00:22 +112: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/speaker_order_and_keepalive_test.dart: 保活①：App 重启后凭本地场次线索自动恢复出声（并从游标续播）
00:23 +113: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/loop_segment_hint_test.dart: R19：服务端已回带份数时直接用，不再多打一次预览
00:23 +114: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/loop_segment_hint_test.dart: R19：服务端已回带份数时直接用，不再多打一次预览
00:23 +115: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/speaker_order_and_keepalive_test.dart: 保活③：本地没有场次线索时监督者不擅自出声
00:23 +116: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/speaker_order_and_keepalive_test.dart: 保活④：原生桥的 start/stop 走 starvoice/keep_alive 且参数正确
00:23 +117: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：钱包时长摘要展示预充余额与本月免费剩余
00:25 +118: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：钱包时长摘要展示预充余额与本月免费剩余
00:25 +119: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：钱包时长摘要展示预充余额与本月免费剩余
00:25 +120: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：钱包时长摘要展示预充余额与本月免费剩余
00:25 +121: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/wallet_page_test.dart: 扫码充值：生成收款单并展示微信收款码
00:25 +122: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：静态子页导航 — 官方客服提示与关于页版本
00:25 +123: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：静态子页导航 — 官方客服提示与关于页版本
00:26 +124: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：隐私政策子页展示初稿提示
00:26 +125: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：隐私政策子页展示初稿提示
00:26 +126: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：隐私政策子页展示初稿提示
00:26 +127: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：隐私政策子页展示初稿提示
00:26 +128: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：隐私政策子页展示初稿提示
00:26 +129: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：隐私政策子页展示初稿提示
00:26 +130: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：隐私政策子页展示初稿提示
00:26 +131: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：隐私政策子页展示初稿提示
00:26 +132: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/profile_page_test.dart: 我的页：隐私政策子页展示初稿提示
00:27 +133: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/home_live_entry_test.dart: 首页开播入口：空场次引导创建并落到新建页
00:27 +134: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/home_live_entry_test.dart: 首页开播入口：空场次引导创建并落到新建页
00:27 +135: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/home_live_entry_test.dart: 首页开播入口：空场次引导创建并落到新建页
00:27 +136: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/home_live_entry_test.dart: 首页开播入口：空场次引导创建并落到新建页
00:27 +137: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/home_live_entry_test.dart: 首页开播入口：空场次引导创建并落到新建页
00:29 +138: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/script_flow_test.dart: 首页「话术生成」入口：生成话术 → 编辑保存 → 返回后数量刷新
00:29 +139: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/script_flow_test.dart: 首页「话术生成」入口：生成话术 → 编辑保存 → 返回后数量刷新
00:30 +140: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/script_flow_test.dart: 首页「话术生成」入口：生成话术 → 编辑保存 → 返回后数量刷新
00:30 +141: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/script_generate_page_test.dart: 空态：默认餐饮行业、商品表单字段与空态提示齐全
00:31 +142: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_page_test.dart: 空态：无音色时提示去录制并展示引导按钮
00:32 +143: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_page_test.dart: 空态：无音色时提示去录制并展示引导按钮
00:32 +144: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_page_test.dart: 空态：无音色时提示去录制并展示引导按钮
00:32 +145: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/script_generate_page_test.dart: 生成成功：展示可开播话术卡片
00:32 +146: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_page_test.dart: 预设音色：分组默认折叠，展开后可试听、可设为默认并刷新默认卡
00:32 +147: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/script_generate_page_test.dart: 命中拦截级敏感词：红色警示条展示命中词并标注不可开播
00:32 +148: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_page_test.dart: 试听走独立播放器：不占用助播出声通道
00:33 +149: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/script_generate_page_test.dart: DeepSeek 生成失败：SnackBar 透传中文错误
00:33 +150: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/script_generate_page_test.dart: DeepSeek 生成失败：SnackBar 透传中文错误
00:33 +151: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/script_generate_page_test.dart: DeepSeek 生成失败：SnackBar 透传中文错误
00:33 +152: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_page_test.dart: 克隆状态流转：轮询把 pending 推进到 ready
00:33 +153: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_page_test.dart: 试听：调服务端真实合成接口并本机播放（档 A）
00:33 +154: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_page_test.dart: 试听：服务端不可用时提示试听失败
00:33 +155: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_page_test.dart: 预设试听（方案 A）：带 previewUrl 直连静态音频，不再走合成接口
00:33 +156: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_page_test.dart: 预设试听（方案 A）：无 previewUrl 时回落真合成接口
00:33 +157: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_page_test.dart: 删除：取消不删除，确认后卡片移除
00:33 +158: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_page_test.dart: 刷新按钮：重新拉取最新列表
00:34 +159: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/recording_page_test.dart: 录音页冒烟：进入 → 录音并完成第 1 段 → 进度刷新
00:34 +160: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_list_page_test.dart: 空态：无开播配置时展示引导文案与「去创建」按钮
00:35 +161: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_list_page_test.dart: 空态：无开播配置时展示引导文案与「去创建」按钮
00:35 +162: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_list_page_test.dart: 列表分段：草稿 / 就绪·合成中·直播中 / 已结束分组展示，摘要含绑定资源名
00:35 +163: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_list_page_test.dart: 火山预设音色配置：卡片摘要展示「音色：名称（火山预设）」
00:35 +164: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_list_page_test.dart: 合成中（processing）并入进行中分段：展示「合成中」徽章并受删除保护
00:35 +165: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_list_page_test.dart: 就绪配置无列表内「开播」按钮：删除禁用不弹确认框
00:35 +166: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_agreement_page_test.dart: 声音授权冒烟：首页去签署 → 协议页阅读 → 勾选 → 签署成功返回首页刷新
00:36 +167: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_agreement_page_test.dart: 声音授权冒烟：首页去签署 → 协议页阅读 → 勾选 → 签署成功返回首页刷新
00:36 +168: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_agreement_page_test.dart: 声音授权冒烟：首页去签署 → 协议页阅读 → 勾选 → 签署成功返回首页刷新
00:37 +169: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_agreement_page_test.dart: 声音授权冒烟：首页去签署 → 协议页阅读 → 勾选 → 签署成功返回首页刷新
00:37 +170: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_agreement_page_test.dart: 声音授权冒烟：首页去签署 → 协议页阅读 → 勾选 → 签署成功返回首页刷新
00:37 +171: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_agreement_page_test.dart: 声音授权冒烟：首页去签署 → 协议页阅读 → 勾选 → 签署成功返回首页刷新
00:38 +172: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_controller_test.dart: load 拉取列表，pollStatus 把 pending 轮询推进到 ready 后停止
00:38 +173: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_controller_test.dart: deleteVoice 成功移除；删除不存在抛出 VOICE_NOT_FOUND
00:38 +174: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_controller_test.dart: load 不会清空已拉取的预设目录（下拉刷新并发场景回归）
00:38 +175: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_controller_test.dart: setDefaultPreset 成功回填生效默认音色，且 load 后仍保留
00:38 +176: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/interaction_stats_test.dart: R45：展示收到/有效/已回/因频次漏掉，并列出挡掉的无效弹幕
00:38 +177: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/interaction_stats_test.dart: R45：展示收到/有效/已回/因频次漏掉，并列出挡掉的无效弹幕
00:38 +178: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/interaction_stats_test.dart: R45：展示收到/有效/已回/因频次漏掉，并列出挡掉的无效弹幕
00:39 +179: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/interaction_stats_test.dart: R45：展示收到/有效/已回/因频次漏掉，并列出挡掉的无效弹幕
00:39 +180: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/assistant_speaker_controller_test.dart: R77：stop() 取消「两条之间」的等待，不会再推进下一条
00:39 +181: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/interaction_stats_test.dart: R45：频次偏紧时给出可执行建议（漏掉的比回出去的还多）
00:39 +182: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/interaction_stats_test.dart: R45：频次偏紧时给出可执行建议（漏掉的比回出去的还多）
00:39 +183: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/assistant_speaker_controller_test.dart: 队列有条目：拉取后交播放器播完，累计 +1 并回到监听态
00:39 +184: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/interaction_stats_test.dart: R45：频次正常时不打扰（不显示建议）
00:39 +185: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/interaction_stats_test.dart: R45：频次正常时不打扰（不显示建议）
00:39 +186: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/interaction_stats_test.dart: R45：频次正常时不打扰（不显示建议）
00:39 +187: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/interaction_stats_test.dart: R45：频次正常时不打扰（不显示建议）
00:39 +188: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/interaction_stats_test.dart: R45：频次正常时不打扰（不显示建议）
00:39 +189: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/assistant_speaker_controller_test.dart: R53：场次被删后自动停止轮询，并留下原因
00:39 +190: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/assistant_speaker_controller_test.dart: R61：一次拉一批进本地缓冲；不再轮询也能把整批播完
00:39 +191: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/assistant_speaker_controller_test.dart: R58：出声上下文只改「不抢焦点」，其余保持系统默认
00:39 +192: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/assistant_speaker_controller_test.dart: R63：同时驱动 tick 与播放循环，也不会重叠播放（同一时刻只有一条在播）
00:40 +193: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/assistant_speaker_controller_test.dart: R74/R78/C：本场中断恢复 —— 只恢复**游标**，不重播本地旧 URL
00:40 +194: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/assistant_speaker_controller_test.dart: R78：上一场的残句不会被恢复（场次对不上就整队丢弃）
00:40 +195: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_loop_bind_test.dart: 新建开播配置：点选循环台本后保存，loopScriptId 落库
00:41 +196: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_loop_bind_test.dart: 新建开播配置：点选循环台本后保存，loopScriptId 落库
00:42 +197: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_loop_bind_test.dart: 新建开播配置：点选循环台本后保存，loopScriptId 落库
00:42 +198: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_loop_bind_test.dart: 新建开播配置：点选循环台本后保存，loopScriptId 落库
00:42 +199: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_loop_bind_test.dart: 新建开播配置：点选循环台本后保存，loopScriptId 落库
00:42 +200: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_loop_bind_test.dart: 新建开播配置：点选循环台本后保存，loopScriptId 落库
00:42 +201: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_loop_bind_test.dart: 新建开播配置：点选循环台本后保存，loopScriptId 落库
00:42 +202: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_loop_bind_test.dart: 新建开播配置：点选循环台本后保存，loopScriptId 落库
00:42 +203: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/live_loop_bind_test.dart: 编辑已绑配置：摘要预填，解绑后保存 loopScriptId 置空
00:42 +204: /home/runner/work/zhuboaizhushou/zhuboaizhushou/app/test/voice_library_flow_test.dart: 首页「音色库」入口：显示音色数量并进入音色库、空态引导录音
00:44 +205: All tests passed!

---- integration test output ----
