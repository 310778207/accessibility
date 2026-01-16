/// 无障碍插件
/// 
/// 提供文本转语音(TTS)、触感反馈和语义标签支持
/// 
/// 使用示例：
/// ```dart
/// import 'package:accessibility_plugin/accessibility_plugin.dart';
/// 
/// // 初始化服务
/// final service = AccessibilityService();
/// await service.initialize();
/// 
/// // 使用按钮组件
/// AccessibilityButton(
///   label: '保存',
///   onTap: () {
///     // 处理点击
///   },
///   child: Icon(Icons.save),
/// )
/// ```
library accessibility_plugin;

export 'src/accessibility_service.dart';
export 'src/accessibility_widget.dart';
export 'src/haptic_type.dart';
