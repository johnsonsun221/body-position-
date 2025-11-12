# PostureDetector - iOS 坐姿检测应用

一个使用 Apple Vision 框架进行实时坐姿检测的 iOS 应用。

## 功能特性

- ✅ 实时相机预览
- ✅ 人体姿态检测（使用 Vision 框架）
- ✅ 智能坐姿分析
- ✅ 实时反馈和建议
- ✅ 视觉状态指示器

## 技术栈

- **SwiftUI**: 现代化 UI 框架
- **AVFoundation**: 相机访问和视频捕获
- **Vision**: 人体姿态检测 API
- **Combine**: 响应式编程

## 系统要求

- iOS 15.0+
- Xcode 15.0+
- iPhone（需要真机测试，模拟器无法使用相机）

## 项目结构

```
PostureDetector/
├── PostureDetector/
│   ├── PostureDetectorApp.swift    # 应用入口
│   ├── Info.plist                   # 配置文件（包含相机权限）
│   ├── Views/                       # UI 视图
│   │   ├── ContentView.swift        # 主界面
│   │   └── CameraView.swift         # 相机预览视图
│   ├── ViewModels/                  # 视图模型
│   │   └── PostureViewModel.swift   # 主要业务逻辑
│   ├── Services/                    # 服务层
│   │   ├── CameraManager.swift      # 相机管理
│   │   ├── PoseDetector.swift       # 姿态检测
│   │   └── PostureAnalyzer.swift    # 坐姿分析算法
│   └── Assets.xcassets/             # 资源文件
└── PostureDetector.xcodeproj/       # Xcode 项目文件
```

## 如何使用

### 1. 在 Xcode 中打开项目

```bash
cd PostureDetector
open PostureDetector.xcodeproj
```

### 2. 配置签名

1. 在 Xcode 中选择项目
2. 选择 "Signing & Capabilities" 标签
3. 选择你的开发团队（可以使用免费 Apple ID）

### 3. 连接 iPhone 并运行

1. 使用数据线连接你的 iPhone
2. 在 Xcode 顶部选择你的设备
3. 点击运行按钮（⌘R）或点击播放图标
4. 首次运行需要在 iPhone 上信任开发者证书：
   - 设置 → 通用 → VPN 与设备管理 → 点击你的 Apple ID → 信任

### 4. 授予相机权限

应用首次启动时会请求相机权限，点击"允许"。

## 坐姿检测原理

应用会检测以下三个关键指标：

### 1. 头部对齐
- 检测鼻子和颈部的相对位置
- 理想角度：< 15°（相对于垂直线）
- 不良姿势：头部过度前倾

### 2. 肩膀水平
- 比较左右肩膀的高度差
- 理想差异：< 5%
- 不良姿势：肩膀明显倾斜

### 3. 背部角度
- 测量背部相对于垂直线的角度
- 理想范围：70° - 110°
- 不良姿势：过度前倾或后仰

## 状态指示

- 🟢 绿色 - 坐姿正确
- 🟠 橙色 - 需要调整
- 🔴 红色 - 坐姿不良
- ⚪ 灰色 - 正在检测

## 真机测试说明

### 为什么必须用真机？
- 模拟器不支持相机功能
- 姿态检测需要真实的视频输入

### 免费开发者账号限制
使用免费 Apple ID 时：
- ✅ 可以安装和测试应用
- ⚠️ 证书每 7 天过期一次
- ⚠️ 最多支持 3 台设备
- 需要重新签名：在 Xcode 中重新运行即可

### 付费开发者账号优势（$99/年）
- 证书有效期 1 年
- 无设备限制
- 可以使用 TestFlight 分发
- 可以发布到 App Store

## 开发路线图

- [x] 基础项目架构
- [x] 相机集成
- [x] 姿态检测
- [x] 坐姿分析算法
- [x] 基础 UI 界面
- [ ] 震动反馈
- [ ] 声音提示
- [ ] 数据持久化（记录历史）
- [ ] 统计图表
- [ ] 自定义阈值设置
- [ ] 性能优化

## 常见问题

### Q: 为什么检测不到人体？
A: 确保：
- 光线充足
- 整个上半身都在镜头中
- 坐在相机前方 1-2 米处

### Q: 检测不准确怎么办？
A:
- 调整相机角度，与眼睛平齐
- 避免复杂背景
- 穿着与背景颜色对比明显的衣服

### Q: 应用闪退或无法启动？
A:
- 检查是否授予了相机权限
- 重新信任开发者证书
- 重新构建项目

## 许可证

本项目为个人学习项目。

## 贡献

欢迎提交 Issue 和 Pull Request！
