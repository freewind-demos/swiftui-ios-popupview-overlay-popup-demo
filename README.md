# SwiftUI iOS PopupView Overlay Popup Demo

## 简介

这个 Demo 演示 `PopupView` 如何在 SwiftUI 中挂浮层。

## 快速开始

### 环境要求

- Xcode 15+
- XcodeGen
- iOS 17+

### 运行

```bash
cd swiftui-ios-popupview-overlay-popup-demo
xcodegen generate
open SwiftUIiOSPopupViewOverlayPopupDemo.xcodeproj
```

## 注意事项

- 浮层内部状态单独放进 `PopupCard`。
- 重点看 `.popup(isPresented:)` 与 `customize` 链式配置。

## 教程

1. `showingPopup` 只负责显隐。
2. 浮层内容可拆成独立子视图，避免状态更新问题。
3. 类型、位置、背景、自动隐藏时间都由 `customize` 决定。

## 关键代码

- `Sources/ContentView.swift`
