# 迁移指南

本指南帮助您从项目中的 `AccessibilityService` 和 `AccessibilityButton` 迁移到独立的 `accessibility_plugin` 插件。

## 主要变化

### 1. 依赖管理

**之前：**
- 代码直接位于 `lib/utils/` 目录
- 依赖项目特定的 `moduleProvider` 和 `SharedPreferencesUtils`

**现在：**
- 作为独立插件，位于 `accessibility_plugin/` 目录
- 移除了对项目特定依赖的引用
- 使用可配置的语言检测器和 SharedPreferences 键名

### 2. 导入语句

**之前：**
```dart
import '../utils/accessibility_service.dart';
import '../utils/accessibility_widget.dart';
```

**现在：**
```dart
import 'package:accessibility_plugin/accessibility_plugin.dart';
```

### 3. AccessibilityService 初始化

**之前：**
```dart
final service = AccessibilityService();
await service.initialize();
// 自动从 moduleProvider 获取语言
```

**现在：**
```dart
final service = AccessibilityService();

// 可选：设置语言检测器（如果需要自动检测语言）
service.setLanguageDetector(() {
  // 返回当前应用的语言代码
  final locale = moduleProvider.locale; // 你的项目逻辑
  return locale == "en" ? "en-US" : "zh-CN";
});

await service.initialize(
  language: 'zh-CN', // 或使用语言检测器
);
```

### 4. SharedPreferences 键名

**之前：**
```dart
// 使用固定的 StoreKey.kAccessibilityEnabled
```

**现在：**
```dart
// 可选：自定义键名
service.setPreferencesKey('your_custom_key');
```

### 5. 使用方式

其他使用方式保持不变：

```dart
// 朗读文本
await service.speak('文本内容');

// 触感反馈
service.hapticFeedback(type: HapticType.medium);

// 使用组件
AccessibilityButton(
  label: '按钮',
  onTap: () {},
  child: Icon(Icons.add),
)
```

## 迁移步骤

1. **添加插件依赖**

   在 `pubspec.yaml` 中添加：
   ```yaml
   dependencies:
     accessibility_plugin:
       path: ./accessibility_plugin
   ```

2. **更新导入语句**

   将所有文件中的导入语句从：
   ```dart
   import '../utils/accessibility_service.dart';
   import '../utils/accessibility_widget.dart';
   ```
   
   改为：
   ```dart
   import 'package:accessibility_plugin/accessibility_plugin.dart';
   ```

3. **更新初始化代码**

   在应用启动时，设置语言检测器（如果需要）：
   ```dart
   final service = AccessibilityService();
   
   // 设置语言检测器
   service.setLanguageDetector(() {
     final locale = moduleProvider.locale;
     return locale == "en" ? "en-US" : "zh-CN";
   });
   
   await service.initialize();
   ```

4. **测试功能**

   确保所有无障碍功能正常工作。

## 兼容性说明

- ✅ `AccessibilityService` 的 API 保持兼容
- ✅ `AccessibilityButton` 的 API 保持兼容
- ✅ `AccessibilityText` 的 API 保持兼容
- ✅ `AccessibilityContainer` 的 API 保持兼容
- ✅ `HapticType` 枚举保持兼容

## 注意事项

1. 如果您的项目使用了自定义的 SharedPreferences 键名，请使用 `setPreferencesKey()` 方法设置
2. 语言检测现在需要显式配置，如果不需要自动检测，可以直接在 `initialize()` 中指定语言
3. 插件是独立的，可以轻松在其他项目中复用
