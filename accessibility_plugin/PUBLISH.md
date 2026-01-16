# 发布到 pub.dev 指南

## 发布前检查清单

### 1. 更新版本号
在 `pubspec.yaml` 中更新版本号：
```yaml
version: 1.0.0  # 格式：主版本号.次版本号.修订号
```

### 2. 更新 CHANGELOG.md
记录本次版本的变更内容。

### 3. 更新 README.md
确保 README 包含：
- ✅ 清晰的功能描述
- ✅ 安装说明
- ✅ 使用示例
- ✅ API 文档

### 4. 检查代码质量
```bash
cd accessibility_plugin
flutter analyze
flutter test
```

### 5. 更新仓库信息
在 `pubspec.yaml` 中更新：
- `homepage`: GitHub 仓库地址
- `repository`: GitHub 仓库地址
- `issue_tracker`: GitHub Issues 地址

### 6. 验证 pubspec.yaml
```bash
flutter pub publish --dry-run
```

这会检查：
- ✅ pubspec.yaml 格式是否正确
- ✅ 所有必需的文件是否存在
- ✅ 依赖版本是否有效
- ✅ 是否有未提交的文件

### 7. 发布到 pub.dev
```bash
flutter pub publish
```

## 发布步骤

1. **准备 Git 仓库**
   ```bash
   cd accessibility_plugin
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin https://github.com/yourusername/accessibility_plugin.git
   git push -u origin main
   ```

2. **更新 pubspec.yaml 中的仓库信息**
   - 将 `yourusername` 替换为你的 GitHub 用户名

3. **运行发布前检查**
   ```bash
   flutter pub publish --dry-run
   ```

4. **发布**
   ```bash
   flutter pub publish
   ```
   
   需要输入：
   - pub.dev 账号邮箱
   - pub.dev 账号密码或访问令牌

5. **验证发布**
   访问 https://pub.dev/packages/accessibility_plugin 查看你的包

## 后续版本发布

1. 更新 `pubspec.yaml` 中的版本号
2. 更新 `CHANGELOG.md`
3. 提交更改
4. 创建 Git tag
5. 运行 `flutter pub publish`

## 注意事项

- ⚠️ 发布后无法删除包，只能发布新版本
- ⚠️ 确保所有敏感信息已移除
- ⚠️ 确保 LICENSE 文件存在
- ⚠️ 确保 README.md 格式正确
- ⚠️ 确保代码通过所有测试

## 版本号规则

- **主版本号**：不兼容的 API 变更
- **次版本号**：向后兼容的功能新增
- **修订号**：向后兼容的问题修复

示例：
- `1.0.0` → `1.0.1`：修复 bug
- `1.0.0` → `1.1.0`：新增功能
- `1.0.0` → `2.0.0`：重大变更
