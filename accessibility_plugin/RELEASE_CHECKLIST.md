# 发布检查清单

## ✅ 已完成

- [x] 创建独立的插件目录结构
- [x] 移除项目特定依赖
- [x] 配置 pubspec.yaml（符合 pub.dev 要求）
- [x] 创建完整的文档（README, CHANGELOG, LICENSE）
- [x] 创建示例应用
- [x] 代码分析通过（flutter analyze）
- [x] 发布前验证通过（flutter pub publish --dry-run）
- [x] 创建 .pubignore 文件
- [x] 创建发布指南（PUBLISH.md）

## 📋 发布前需要完成的步骤

### 1. 创建 GitHub 仓库

```bash
cd accessibility_plugin
git init
git add .
git commit -m "Initial commit: Accessibility Plugin v1.0.0"
git branch -M main
git remote add origin https://github.com/yourusername/accessibility_plugin.git
git push -u origin main
```

### 2. 更新 pubspec.yaml 中的仓库信息

将以下内容中的 `yourusername` 替换为你的 GitHub 用户名：

```yaml
homepage: https://github.com/yourusername/accessibility_plugin
repository: https://github.com/yourusername/accessibility_plugin
issue_tracker: https://github.com/yourusername/accessibility_plugin/issues
```

### 3. 创建 Git Tag（可选但推荐）

```bash
git tag v1.0.0
git push origin v1.0.0
```

### 4. 最终验证

```bash
# 确保代码分析通过
flutter analyze

# 确保发布前验证通过
flutter pub publish --dry-run
```

### 5. 发布到 pub.dev

```bash
flutter pub publish
```

需要输入：
- pub.dev 账号邮箱
- pub.dev 账号密码或访问令牌

如果没有账号，需要先注册：https://pub.dev/

## 📝 发布后

1. 访问 https://pub.dev/packages/accessibility_plugin 查看你的包
2. 等待审核（通常几分钟到几小时）
3. 包通过审核后，其他开发者就可以使用了

## 🔄 后续版本发布流程

1. 更新 `pubspec.yaml` 中的版本号
2. 更新 `CHANGELOG.md` 记录变更
3. 提交更改并创建新的 Git tag
4. 运行 `flutter pub publish`

## ⚠️ 重要提示

- 发布后无法删除包，只能发布新版本
- 确保所有敏感信息已移除
- 确保 LICENSE 文件存在
- 确保 README.md 格式正确
- 确保代码通过所有测试

## 📚 相关文档

- [pub.dev 发布指南](https://dart.dev/tools/pub/publishing)
- [Flutter 包开发指南](https://flutter.dev/docs/development/packages-and-plugins/developing-packages)
