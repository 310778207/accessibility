import 'package:flutter/material.dart';
import 'accessibility_service.dart';
import 'haptic_type.dart';

/// 可访问性按钮 Widget
/// 自动添加语义标签和语音反馈
class AccessibilityButton extends StatelessWidget {
  /// 子组件
  final Widget child;

  /// 按钮标签文本
  final String label;

  /// 点击提示文本
  final String? onTapHint;

  /// 点击回调
  final VoidCallback? onTap;

  /// 是否启用
  final bool enabled;

  /// 是否在点击时自动朗读标签
  final bool speakOnTap;

  /// 朗读文本模板，{0} 会被替换为 label
  final String? speakTemplate;

  /// 是否在点击时触发触感反馈
  final bool hapticOnTap;

  /// 触感反馈类型
  final HapticType? hapticType;

  const AccessibilityButton({
    Key? key,
    required this.child,
    required this.label,
    this.onTapHint,
    this.onTap,
    this.enabled = true,
    this.speakOnTap = true,
    this.speakTemplate,
    this.hapticOnTap = false,
    this.hapticType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      onTapHint: onTapHint ?? label,
      child: InkWell(
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        onTap: enabled
            ? () {
                // 触发触感反馈
                if (hapticOnTap) {
                  final service = AccessibilityService();
                  service.hapticFeedback(
                    type: hapticType ?? HapticType.medium,
                  );
                }
                
                // 朗读文本
                if (speakOnTap) {
                  final text = speakTemplate?.replaceAll('{0}', label) ?? label;
                  AccessibilityService().speak(text);
                }
                
                onTap?.call();
              }
            : null,
        child: child,
      ),
    );
  }
}

/// 可访问性文本 Widget
/// 为文本添加语义标签
class AccessibilityText extends StatelessWidget {
  /// 文本内容
  final String text;

  /// 语义标签（如果与文本不同）
  final String? label;

  /// 是否作为标题
  final bool isHeader;

  /// 文本样式
  final TextStyle? style;

  const AccessibilityText({
    Key? key,
    required this.text,
    this.label,
    this.isHeader = false,
    this.style,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: isHeader,
      label: label ?? text,
      child: Text(
        text,
        style: style,
      ),
    );
  }
}

/// 可访问性容器 Widget
/// 为任意 Widget 添加语义标签
class AccessibilityContainer extends StatelessWidget {
  /// 子组件
  final Widget child;

  /// 语义标签
  final String label;

  /// 是否可点击
  final bool isButton;

  /// 是否启用
  final bool enabled;

  /// 点击回调
  final VoidCallback? onTap;

  /// 是否在点击时自动朗读
  final bool speakOnTap;

  /// 是否在点击时触发触感反馈
  final bool hapticOnTap;

  /// 触感反馈类型
  final HapticType? hapticType;

  const AccessibilityContainer({
    Key? key,
    required this.child,
    required this.label,
    this.isButton = false,
    this.enabled = true,
    this.onTap,
    this.speakOnTap = true,
    this.hapticOnTap = true,
    this.hapticType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget widget = Semantics(
      label: label,
      button: isButton,
      enabled: enabled,
      child: child,
    );

    if (onTap != null && enabled) {
      widget = GestureDetector(
        onTap: () {
          // 触发触感反馈
          if (hapticOnTap) {
            final service = AccessibilityService();
            service.hapticFeedback(
              type: hapticType ?? HapticType.medium,
            );
          }
          
          // 朗读文本
          if (speakOnTap) {
            AccessibilityService().speak(label);
          }
          
          onTap?.call();
        },
        child: widget,
      );
    }

    return widget;
  }
}
