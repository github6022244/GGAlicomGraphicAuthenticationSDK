# GGAlicomGraphicAuthenticationSDK

阿里 GT4 图形验证码封装 SDK，底层依赖 AlicomCaptcha4 XCFramework，最低支持 iOS 15。

> ⚠️ **重要**：SDK 包含 Objective-C 分类，无论使用 CocoaPods 还是 SPM 接入，都必须在主工程配置 `-ObjC`，否则会出现方法找不到导致的崩溃。

***

## 环境要求

- iOS 15.0+
- Xcode 14+

***

## 接入方式

### 1. CocoaPods

在 Podfile 中添加：

```ruby
pod 'GGAlicomGraphicAuthenticationSDK'
```

执行安装：

```bash
pod install
```

> Pod 会自动带入 `AlicomCaptcha4.bundle` 资源，**无需手动添加**。

### 2. SPM（Swift Package Manager）

> ⚠️ SPM 不会自动携带资源 bundle，需手动添加。

**步骤 1：添加包依赖**

```swift
dependencies: [
    .package(url: "https://github.com/github6022244/GGAlicomGraphicAuthenticationSDK.git", from: "0.1.8")
]
```

本地调试写法：

```swift
.package(path: "仓库本地路径")
```

**步骤 2：手动添加资源（SPM 必做）**

将仓库中的 `GGAlicomGraphicAuthenticationSDK/Assets/AlicomCaptcha4.bundle` 拖入项目：

- 勾选 **Copy items if needed**
- 选中 App 主 Target
- 确认已加入 **Build Phases → Copy Bundle Resources**

**步骤 3：通用配置**

在主工程 **Build Settings → Other Linker Flags** 中添加：

```
-ObjC
```

***

## 使用示例

```objc
#import <GGAlicomGraphicAuthenticationSDK/GGAlicomGraphicAuthManager.h>

[GGAlicomGraphicAuthManager startAuthWithBizId:@"业务BizId"
                                    completion:^(BOOL success, NSString *token, NSError *error) {
    if (success) {
        NSLog(@"验证成功，token = %@", token);
    } else {
        NSLog(@"验证失败：%@", error.localizedDescription);
    }
}];
```

***

## 常见问题

**1. 错误 `-20002 Missed resource: gt4-index-alicom.html`**

资源 bundle 未打进主包。请检查：

- CocoaPods：确认 `pod install` 已正确执行
- SPM：确认 `AlicomCaptcha4.bundle` 已加入 **Copy Bundle Resources**

**2. 崩溃 `unrecognized selector`**

缺少 `-ObjC` 链接标记，请检查 **Other Linker Flags** 配置。

***

## 作者

15991163 · <1563084860@qq.com>

## 协议

MIT 协议，详见 [LICENSE](LICENSE) 文件。
