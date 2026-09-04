# 瑞享商城 (RuixiangMall)

SwiftUI 演示 App：底部四个 Tab（帖子 / 商品 / 消息 / 我的），帖子页展示 5 条测试数据，其余页面为占位空状态。

## 环境要求

- macOS 14.5 或更高
- Xcode 16 或更高（工程使用了 Xcode 16 的文件夹同步特性）
- iOS 17.0+ 的 iPhone 或模拟器

## 运行步骤

1. 双击 `RuixiangMall.xcodeproj` 用 Xcode 打开
2. 首次打开：点左侧项目 → TARGETS → RuixiangMall → Signing & Capabilities → Team 选择你的 Apple ID（免费账号即可）
3. 顶部设备选择器选一台 iPhone 模拟器，或用数据线连上真机并选中
4. 点 ▶ Run

真机运行如提示"不受信任的开发者"：iPhone 设置 → 通用 → VPN与设备管理 → 信任你的 Apple ID。

## 目录结构

```
RuixiangMall/
├── RuixiangMallApp.swift      # App 入口
├── ContentView.swift          # 四个 Tab
├── Theme.swift                # 主题色
├── Models/
│   ├── Models.swift           # User / Post / Product 数据模型
│   └── MockData.swift         # 5 条帖子测试数据（改这里即可换内容）
├── Views/
│   ├── PostListView.swift     # 帖子列表
│   ├── PostCardView.swift     # 帖子卡片（头像、用户名、标题、内容、图片、标签、观看/评论/点赞、商品）
│   └── PlaceholderViews.swift # 商品 / 消息 / 我的 占位页
└── Assets.xcassets
```

## 说明

- 帖子图片和商品图片使用 `https://picsum.photos` 在线占位图，需要联网；无网络时显示灰色占位块
- 用户头像使用 SF Symbols 图标 + 彩色圆形背景
- 如需替换为本地图片，把图片拖入 `Assets.xcassets`，并在 `PostCardView.swift` 中将 `RemoteImage` 换成 `Image("图片名")`
