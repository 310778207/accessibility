import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'haptic_type.dart';

/// 语言检测回调函数类型
/// 返回语言代码（如 "zh-CN", "en-US"）
typedef LanguageDetector = String Function();

/// 无障碍服务类
/// 提供文本转语音(TTS)和语义服务功能
class AccessibilityService {
  static AccessibilityService? _instance;
  FlutterTts? _flutterTts;
  bool _isInitialized = false;
  bool _isEnabled = true; // 无障碍功能开关，默认开启
  
  /// 语言检测器，用于自动检测当前语言
  LanguageDetector? _languageDetector;
  
  /// SharedPreferences 键名，用于保存开关状态
  String _prefsKey = 'accessibility_enabled';

  // 私有构造函数
  AccessibilityService._();

  /// 单例获取方法
  factory AccessibilityService() {
    _instance ??= AccessibilityService._();
    return _instance!;
  }

  /// 设置语言检测器
  /// [detector] 语言检测回调函数
  void setLanguageDetector(LanguageDetector? detector) {
    _languageDetector = detector;
  }

  /// 设置 SharedPreferences 键名
  /// [key] 用于保存开关状态的键名
  void setPreferencesKey(String key) {
    _prefsKey = key;
  }

  /// 初始化 TTS 服务
  /// [language] 可选，指定语言代码（如 "zh-CN", "en-US"），如果不提供则使用语言检测器或默认值
  /// [speechRate] 语音速率，默认 0.5
  /// [volume] 音量，默认 1.0
  /// [pitch] 音调，默认 1.0
  /// [loadEnabledState] 是否从 SharedPreferences 加载开关状态，默认 true
  Future<void> initialize({
    String? language,
    double speechRate = 0.5,
    double volume = 1.0,
    double pitch = 1.0,
    bool loadEnabledState = true,
  }) async {
    if (_isInitialized) {
      return;
    }

    try {
      // 从 SharedPreferences 加载开关状态
      if (loadEnabledState) {
        await _loadEnabledState();
      }

      _flutterTts = FlutterTts();

      // 确定使用的语言
      String ttsLanguage = language ?? _getDefaultLanguage();

      await _flutterTts!.setLanguage(ttsLanguage);
      await _flutterTts!.setSpeechRate(speechRate);
      await _flutterTts!.setVolume(volume);
      await _flutterTts!.setPitch(pitch);

      _isInitialized = true;
    } catch (e) {
      debugPrint('无障碍服务初始化失败: $e');
    }
  }

  /// 从 SharedPreferences 加载开关状态
  Future<void> _loadEnabledState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isEnabled = prefs.getBool(_prefsKey) ?? true;
    } catch (e) {
      debugPrint('加载无障碍开关状态失败: $e，使用默认值 true');
      _isEnabled = true;
    }
  }

  /// 保存开关状态到 SharedPreferences
  Future<void> _saveEnabledState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_prefsKey, _isEnabled);
    } catch (e) {
      debugPrint('保存无障碍开关状态失败: $e');
    }
  }

  /// 根据语言检测器或默认值获取 TTS 语言
  String _getDefaultLanguage() {
    // 如果设置了语言检测器，使用它
    if (_languageDetector != null) {
      try {
        return _languageDetector!();
      } catch (e) {
        debugPrint('语言检测失败: $e，使用默认语言');
      }
    }
    
    // 默认返回中文
    return 'zh-CN';
  }

  /// 更新 TTS 语言
  /// [language] 语言代码（如 "zh-CN", "en-US"）
  Future<void> updateLanguage(String language) async {
    if (_flutterTts != null) {
      try {
        await _flutterTts!.setLanguage(language);
      } catch (e) {
        debugPrint('更新 TTS 语言失败: $e');
      }
    }
  }

  /// 更新语音速率
  /// [rate] 速率值，范围通常在 0.0 到 1.0 之间
  Future<void> updateSpeechRate(double rate) async {
    if (_flutterTts != null) {
      try {
        await _flutterTts!.setSpeechRate(rate);
      } catch (e) {
        debugPrint('更新语音速率失败: $e');
      }
    }
  }

  /// 更新音量
  /// [volume] 音量值，范围在 0.0 到 1.0 之间
  Future<void> updateVolume(double volume) async {
    if (_flutterTts != null) {
      try {
        await _flutterTts!.setVolume(volume);
      } catch (e) {
        debugPrint('更新音量失败: $e');
      }
    }
  }

  /// 更新音调
  /// [pitch] 音调值，范围通常在 0.5 到 2.0 之间
  Future<void> updatePitch(double pitch) async {
    if (_flutterTts != null) {
      try {
        await _flutterTts!.setPitch(pitch);
      } catch (e) {
        debugPrint('更新音调失败: $e');
      }
    }
  }

  /// 朗读文本
  /// [text] 要朗读的文本
  /// [interrupt] 是否中断之前的播放，默认 true
  /// [useSemantics] 是否同时使用语义服务，默认 true
  Future<void> speak(
    String text, {
    bool interrupt = true,
    bool useSemantics = true,
  }) async {
    // 如果无障碍功能已关闭，直接返回
    if (!_isEnabled) {
      return;
    }

    if (text.isEmpty) {
      return;
    }

    // 使用 TTS 播放语音
    if (_flutterTts != null && _isInitialized) {
      try {
        if (interrupt) {
          await _flutterTts!.stop(); // 停止之前的播放
        }
        await _flutterTts!.speak(text);
      } catch (e) {
        debugPrint('TTS 播放失败: $e');
      }
    }

    // 同时使用语义服务（如果系统有屏幕阅读器，会提供额外支持）
    if (useSemantics) {
      SemanticsService.announce(text, TextDirection.ltr);
    }
  }

  /// 停止当前播放
  Future<void> stop() async {
    if (_flutterTts != null) {
      try {
        await _flutterTts!.stop();
      } catch (e) {
        debugPrint('停止 TTS 播放失败: $e');
      }
    }
  }

  /// 暂停播放
  Future<void> pause() async {
    if (_flutterTts != null) {
      try {
        await _flutterTts!.pause();
      } catch (e) {
        debugPrint('暂停 TTS 播放失败: $e');
      }
    }
  }

  /// 触发触感反馈
  /// [type] 触感反馈类型，默认中等
  void hapticFeedback({HapticType type = HapticType.medium}) {
    // 如果无障碍功能已关闭，直接返回
    if (!_isEnabled) {
      return;
    }

    try {
      switch (type) {
        case HapticType.light:
          HapticFeedback.lightImpact();
          break;
        case HapticType.medium:
          HapticFeedback.mediumImpact();
          break;
        case HapticType.heavy:
          HapticFeedback.heavyImpact();
          break;
        case HapticType.selection:
          HapticFeedback.selectionClick();
          break;
      }
    } catch (e) {
      // 在某些平台上可能不支持触感反馈，静默失败
      debugPrint('触感反馈失败: $e');
    }
  }

  /// 朗读文本并触发触感反馈
  /// [text] 要朗读的文本
  /// [interrupt] 是否中断之前的播放，默认 true
  /// [useSemantics] 是否同时使用语义服务，默认 true
  /// [hapticType] 触感反馈类型，如果为 null 则不触发触感反馈
  Future<void> speakWithHaptic(
    String text, {
    bool interrupt = true,
    bool useSemantics = true,
    HapticType? hapticType = HapticType.medium,
  }) async {
    // 先触发触感反馈
    if (hapticType != null) {
      hapticFeedback(type: hapticType);
    }
    
    // 然后朗读文本
    await speak(
      text,
      interrupt: interrupt,
      useSemantics: useSemantics,
    );
  }

  /// 检查是否已初始化
  bool get isInitialized => _isInitialized;

  /// 获取无障碍功能开关状态
  bool get isEnabled => _isEnabled;

  /// 设置无障碍功能开关
  /// [enabled] 是否启用无障碍功能
  /// [save] 是否保存到 SharedPreferences，默认 true
  Future<void> setEnabled(bool enabled, {bool save = true}) async {
    if (_isEnabled == enabled) {
      return;
    }

    _isEnabled = enabled;

    // 如果关闭，停止当前播放
    if (!enabled) {
      await stop();
    }

    // 保存到 SharedPreferences
    if (save) {
      await _saveEnabledState();
    }
  }

  /// 切换无障碍功能开关
  /// [save] 是否保存到 SharedPreferences，默认 true
  Future<void> toggleEnabled({bool save = true}) async {
    await setEnabled(!_isEnabled, save: save);
  }

  /// 释放资源
  void dispose() {
    _flutterTts?.stop();
    _flutterTts = null;
    _isInitialized = false;
  }
}
