# iOS 真机安装指南

本指南将帮助你在 iPhone 上安装和测试 PostureDetector 应用。

## 前置要求

### 必需：
- ✅ Mac 电脑（运行 macOS）
- ✅ Xcode 15.0 或更高版本
- ✅ iPhone（iOS 15.0 或更高版本）
- ✅ USB 数据线（用于连接 iPhone 和 Mac）
- ✅ Apple ID（免费账号即可）

### 可选：
- 付费 Apple 开发者账号（$99/年，非必需）

## 步骤 1: 安装 Xcode

1. 打开 Mac App Store
2. 搜索 "Xcode"
3. 点击"获取"下载并安装（约 10-15 GB，需要一些时间）

## 步骤 2: 获取项目代码

### 方法 A: 从 GitHub 克隆（推荐）
```bash
git clone https://github.com/johnsonsun221/body-position-.git
cd body-position-
```

### 方法 B: 下载 ZIP
1. 访问项目的 GitHub 页面
2. 点击绿色的 "Code" 按钮
3. 选择 "Download ZIP"
4. 解压下载的文件

## 步骤 3: 打开项目

1. 进入项目文件夹
2. 双击 `PostureDetector/PostureDetector.xcodeproj` 文件
3. Xcode 将自动打开项目

## 步骤 4: 配置开发者账号和签名

### 4.1 登录 Apple ID（首次使用）

1. 打开 Xcode
2. 菜单栏：`Xcode` → `Settings` (或 `Preferences`)
3. 选择 `Accounts` 标签
4. 点击左下角的 `+` 按钮
5. 选择 `Apple ID`
6. 输入你的 Apple ID 和密码登录

### 4.2 配置项目签名

1. 在 Xcode 左侧的项目导航器中，点击最顶层的 `PostureDetector` 项目
2. 在中间的编辑器中，选择 `TARGETS` 下的 `PostureDetector`
3. 选择 `Signing & Capabilities` 标签
4. **勾选** `Automatically manage signing` 复选框
5. 在 `Team` 下拉菜单中：
   - 选择你的 Apple ID 对应的团队
   - 如果是个人免费账号，会显示你的名字（Personal Team）
6. `Bundle Identifier` 可能需要修改为唯一值：
   - 例如：`com.yourname.posturedetector`（将 yourname 替换为你的名字）

### 常见问题：

**问题：出现红色错误 "Failed to register bundle identifier"**

解决方案：
1. 修改 Bundle Identifier 为唯一值
2. 在 `PRODUCT_BUNDLE_IDENTIFIER` 改为：`com.你的名字.posturedetector`
3. 示例：`com.john.posturedetector`

**问题："No signing certificate found"**

解决方案：
1. 确保在 Xcode Settings → Accounts 中已登录 Apple ID
2. 点击 Accounts 中的 Apple ID，然后点击 "Download Manual Profiles"
3. 重试配置签名

## 步骤 5: 连接 iPhone

1. 使用 USB 数据线连接 iPhone 到 Mac
2. **首次连接时**，iPhone 会弹出提示"要信任此电脑吗？"
   - 点击 **"信任"**
   - 输入 iPhone 密码确认
3. 在 Xcode 顶部工具栏中：
   - 点击设备选择器（默认显示 "iPhone 15 Pro" 等模拟器）
   - 选择你连接的真实 iPhone 设备

## 步骤 6: 构建并运行应用

1. 确保 Xcode 顶部已选择你的 iPhone（不是模拟器）
2. 点击左上角的 **播放按钮 ▶️** 或按 `⌘R`
3. Xcode 将开始构建项目（首次可能需要几分钟）

### 首次运行：信任开发者

**如果出现错误 "Untrusted Developer"**：

1. 在你的 iPhone 上：
2. 打开 **设置** app
3. 滚动到 **通用** → **VPN 与设备管理**（或 **描述文件与设备管理**）
4. 找到你的 Apple ID 开发者描述文件
5. 点击它，然后点击 **"信任..."**
6. 确认信任
7. 返回 Xcode，再次点击运行 ▶️

## 步骤 7: 授予相机权限

1. 应用成功启动后，会弹出权限请求
2. 点击 **"允许"** 授予相机访问权限
3. 应用将开始实时检测你的坐姿

## 使用应用

### 最佳使用方式：

1. **放置手机**：
   - 将 iPhone 放在距离你 1-2 米的位置
   - 手机应与眼睛平齐或稍高
   - 使用手机支架固定（推荐）

2. **调整位置**：
   - 确保整个上半身都在镜头中
   - 包括头部、肩膀和上半身
   - 背景尽量简洁

3. **开始检测**：
   - 坐下并保持自然姿势
   - 应用会实时分析你的坐姿
   - 观察屏幕下方的状态指示器：
     - 🟢 绿色 = 坐姿正确
     - 🟠 橙色 = 需要调整
     - 🔴 红色 = 坐姿不良

4. **根据建议调整**：
   - 查看屏幕下方的具体建议
   - 调整头部、肩膀或背部姿势
   - 保持良好坐姿直到指示器变绿

## 免费开发者账号的限制

使用免费 Apple ID 时：

- ✅ **可以做**：
  - 在自己的设备上安装和测试应用
  - 完整使用所有功能
  - 无限次重新安装

- ⚠️ **限制**：
  - 应用证书每 **7 天过期一次**
  - 过期后需要重新在 Xcode 中运行一次
  - 最多只能在 **3 台设备** 上安装
  - 不能分发给其他人

- 💡 **解决证书过期**：
  - 只需连接 iPhone 到 Mac
  - 在 Xcode 中再次点击运行 ▶️
  - 应用会自动重新签名并安装

## 付费开发者账号的优势（可选）

如果你购买了 Apple Developer Program ($99/年)：

- 证书有效期 1 年
- 无设备数量限制
- 可以使用 TestFlight 分发给 100 名测试用户
- 可以发布到 App Store
- 适合：想要长期使用或分享给朋友

**注册地址**：https://developer.apple.com/programs/

## 常见问题排查

### 问题 1: "Could not launch 应用名称"

**原因**：未信任开发者证书

**解决方案**：
1. 在 iPhone 上：设置 → 通用 → VPN 与设备管理
2. 信任你的开发者描述文件

### 问题 2: 黑屏或无相机画面

**原因**：未授予相机权限

**解决方案**：
1. 在 iPhone 上：设置 → 隐私与安全性 → 相机
2. 找到 PostureDetector
3. 开启权限

### 问题 3: "Developer Mode Required" (iOS 16+)

**原因**：iOS 16+ 需要启用开发者模式

**解决方案**：
1. 在 iPhone 上：设置 → 隐私与安全性 → 开发者模式
2. 开启开发者模式
3. 重启 iPhone
4. 重新运行应用

### 问题 4: 检测不到人体

**可能原因和解决方案**：
- 光线太暗 → 开灯或移到明亮处
- 距离太近或太远 → 调整到 1-2 米
- 上半身不完整 → 确保头到腰部都在镜头中
- 背景复杂 → 换一个简洁背景

### 问题 5: 应用卡顿或崩溃

**解决方案**：
1. 完全关闭应用（双击 Home 键或上滑，向上滑动应用卡片）
2. 重新启动应用
3. 如果仍然有问题，在 Xcode 中重新构建

### 问题 6: "This device is not registered"

**原因**：免费账号设备限制

**解决方案**：
1. 在 developer.apple.com 登录
2. Certificates, Identifiers & Profiles → Devices
3. 移除不用的设备
4. 或使用付费开发者账号

## 调试技巧

### 查看日志输出（如果应用有问题）：

1. 在 Xcode 中运行应用
2. 查看底部的控制台输出
3. 寻找错误信息（红色文本）
4. 将错误信息截图并寻求帮助

### 重新构建项目：

如果遇到奇怪的问题：
1. 菜单栏：`Product` → `Clean Build Folder` (⇧⌘K)
2. 等待清理完成
3. 重新运行项目 (⌘R)

## 进阶：无线调试（可选）

**iOS 17+ 和 Xcode 15+ 支持无线调试**：

1. 首次用 USB 连接并运行应用
2. 在 Xcode 中：`Window` → `Devices and Simulators`
3. 选择你的设备，勾选 `Connect via network`
4. 之后可以拔掉数据线，通过 Wi-Fi 调试

**要求**：
- iPhone 和 Mac 在同一个 Wi-Fi 网络
- 首次必须用 USB 连接建立信任

## 需要帮助？

如果遇到本指南未涵盖的问题：

1. **检查系统要求**：
   - Mac 运行最新版 macOS
   - iPhone 运行 iOS 15.0+
   - Xcode 是最新版本

2. **查看 README.md**：
   - 项目根目录的 README 文件
   - 包含更多技术细节

3. **搜索错误信息**：
   - 复制 Xcode 中的错误信息
   - 在 Google 或 Stack Overflow 搜索

4. **联系支持**：
   - 提交 GitHub Issue
   - 包含错误截图和设备信息

## 总结

恭喜！你现在已经知道如何：
- ✅ 配置 Xcode 和 Apple ID
- ✅ 在真机上安装应用
- ✅ 使用坐姿检测功能
- ✅ 排查常见问题

享受使用 PostureDetector，保持良好坐姿！ 🎉
