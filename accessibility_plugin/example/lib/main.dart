import 'package:flutter/material.dart';
import 'package:accessibility_plugin/accessibility_plugin.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 初始化无障碍服务
  final service = AccessibilityService();
  
  // 设置语言检测器（可选）
  service.setLanguageDetector(() {
    // 这里可以根据你的应用逻辑返回语言代码
    return 'zh-CN'; // 或 'en-US'
  });
  
  // 初始化服务
  await service.initialize(
    language: 'zh-CN',
    speechRate: 0.5,
    volume: 1.0,
    pitch: 1.0,
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Accessibility Plugin Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AccessibilityService _service = AccessibilityService();
  bool _isEnabled = true;

  @override
  void initState() {
    super.initState();
    _isEnabled = _service.isEnabled;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const AccessibilityText(
          text: '无障碍插件示例',
          isHeader: true,
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 无障碍文本示例
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: AccessibilityText(
                text: '欢迎使用无障碍插件',
                label: '欢迎使用无障碍插件，这是一个演示应用',
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 无障碍按钮示例
            AccessibilityButton(
              label: '保存',
              speakOnTap: true,
              hapticOnTap: true,
              hapticType: HapticType.medium,
              onTap: () {
                _service.speak('保存成功');
              },
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.save),
                label: const Text('保存'),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 无障碍按钮示例 - 删除
            AccessibilityButton(
              label: '删除',
              speakOnTap: true,
              hapticOnTap: true,
              hapticType: HapticType.heavy,
              onTap: () {
                _service.speak('删除操作');
              },
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.delete),
                label: const Text('删除'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 无障碍容器示例
            AccessibilityContainer(
              label: '设置区域',
              isButton: true,
              speakOnTap: true,
              hapticOnTap: true,
              onTap: () {
                _service.speak('打开设置');
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.settings),
                    SizedBox(width: 8),
                    Text('设置'),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 40),
            
            // 开关控制
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('无障碍功能: '),
                Switch(
                  value: _isEnabled,
                  onChanged: (value) async {
                    await _service.setEnabled(value);
                    setState(() {
                      _isEnabled = value;
                    });
                    if (value) {
                      _service.speak('无障碍功能已开启');
                    } else {
                      _service.speak('无障碍功能已关闭');
                    }
                  },
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // 测试按钮
            ElevatedButton(
              onPressed: () async {
                await _service.speakWithHaptic(
                  '这是一个测试消息',
                  hapticType: HapticType.selection,
                );
              },
              child: const Text('测试语音和触感反馈'),
            ),
          ],
        ),
      ),
    );
  }
}
