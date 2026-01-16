# Accessibility Plugin

[![pub package](https://img.shields.io/pub/v/accessibility_plugin.svg)](https://pub.dev/packages/accessibility_plugin)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

A Flutter package that provides accessibility features including text-to-speech (TTS), haptic feedback, and semantic labels support.

一个封装无障碍功能的 Flutter 插件，提供文本转语音(TTS)、触感反馈和语义标签支持。

## Features / 功能特性

- ✅ Text-to-Speech (TTS) support / 文本转语音(TTS)支持
- ✅ Haptic feedback (light, medium, heavy, selection) / 触感反馈（轻、中、重、选择）
- ✅ Semantic labels support / 语义标签支持
- ✅ Accessibility button widget / 无障碍按钮组件
- ✅ Accessibility text widget / 无障碍文本组件
- ✅ Accessibility container widget / 无障碍容器组件
- ✅ Persistent enabled state / 开关状态持久化

## Installation / 安装

Add this to your package's `pubspec.yaml` file:

在 `pubspec.yaml` 中添加依赖：

```yaml
dependencies:
  accessibility_plugin: ^1.0.0
```

Then run:

```bash
flutter pub get
```

## 使用方法

### 1. 初始化服务

```dart
import 'package:accessibility_plugin/accessibility_plugin.dart';

// 获取单例实例
final service = AccessibilityService();

// 初始化服务
await service.initialize(
  language: 'zh-CN',  // 可选，默认自动检测
  speechRate: 0.5,    // 语音速率
  volume: 1.0,        // 音量
  pitch: 1.0,         // 音调
);
```

### 2. 设置语言检测器（可选）

```dart
// 设置自定义语言检测器
service.setLanguageDetector(() {
  // 返回当前应用的语言代码
  return 'zh-CN'; // 或 'en-US'
});
```

### 3. 使用无障碍按钮

```dart
AccessibilityButton(
  label: '保存',
  onTap: () {
    // 处理点击事件
    print('保存按钮被点击');
  },
  speakOnTap: true,      // 点击时自动朗读
  hapticOnTap: true,     // 点击时触发触感反馈
  hapticType: HapticType.medium,
  child: Icon(Icons.save),
)
```

### 4. 使用无障碍文本

```dart
AccessibilityText(
  text: '欢迎使用',
  label: '欢迎使用本应用',  // 可选，用于屏幕阅读器
  isHeader: false,
)
```

### 5. 使用无障碍容器

```dart
AccessibilityContainer(
  label: '设置区域',
  isButton: false,
  speakOnTap: true,
  hapticOnTap: true,
  onTap: () {
    // 处理点击
  },
  child: Container(
    // 你的内容
  ),
)
```

### 6. 直接使用服务

```dart
// 朗读文本
await service.speak('你好，世界');

// 触发触感反馈
service.hapticFeedback(type: HapticType.medium);

// 朗读并触发触感反馈
await service.speakWithHaptic(
  '操作完成',
  hapticType: HapticType.selection,
);

// 停止播放
await service.stop();

// 切换开关
await service.toggleEnabled();
```

## API 文档

### AccessibilityService

#### 方法

- `initialize()` - 初始化 TTS 服务
- `speak(String text)` - 朗读文本
- `stop()` - 停止播放
- `pause()` - 暂停播放
- `hapticFeedback()` - 触发触感反馈
- `speakWithHaptic()` - 朗读并触发触感反馈
- `setEnabled(bool enabled)` - 设置开关状态
- `toggleEnabled()` - 切换开关状态
- `updateLanguage(String language)` - 更新语言
- `updateSpeechRate(double rate)` - 更新语音速率
- `updateVolume(double volume)` - 更新音量
- `updatePitch(double pitch)` - 更新音调
- `setLanguageDetector(LanguageDetector detector)` - 设置语言检测器
- `setPreferencesKey(String key)` - 设置 SharedPreferences 键名
- `dispose()` - 释放资源

#### 属性

- `isInitialized` - 是否已初始化
- `isEnabled` - 是否启用

### AccessibilityButton

#### 参数

- `child` (required) - 子组件
- `label` (required) - 按钮标签文本
- `onTap` - 点击回调
- `enabled` - 是否启用，默认 true
- `speakOnTap` - 是否在点击时自动朗读，默认 true
- `hapticOnTap` - 是否在点击时触发触感反馈，默认 false
- `hapticType` - 触感反馈类型
- `speakTemplate` - 朗读文本模板，{0} 会被替换为 label
- `onTapHint` - 点击提示文本

### AccessibilityText

#### 参数

- `text` (required) - 文本内容
- `label` - 语义标签（如果与文本不同）
- `isHeader` - 是否作为标题，默认 false
- `style` - 文本样式

### AccessibilityContainer

#### 参数

- `child` (required) - 子组件
- `label` (required) - 语义标签
- `isButton` - 是否可点击，默认 false
- `enabled` - 是否启用，默认 true
- `onTap` - 点击回调
- `speakOnTap` - 是否在点击时自动朗读，默认 true
- `hapticOnTap` - 是否在点击时触发触感反馈，默认 true
- `hapticType` - 触感反馈类型

### HapticType

触感反馈类型枚举：

- `HapticType.light` - 轻触感反馈
- `HapticType.medium` - 中等触感反馈
- `HapticType.heavy` - 重触感反馈
- `HapticType.selection` - 选择点击反馈

## 注意事项

1. 在使用前需要先调用 `initialize()` 初始化服务
2. 服务是单例模式，使用 `AccessibilityService()` 获取实例
3. 开关状态会自动保存到 SharedPreferences
4. 如果关闭无障碍功能，所有 TTS 和触感反馈都会被禁用
5. 在应用退出时建议调用 `dispose()` 释放资源

## 许可证

MIT License
