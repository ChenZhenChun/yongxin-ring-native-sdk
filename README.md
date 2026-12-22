# yongxin-ring-native-sdk

供 uts-yongxin-ring-sdk 使用的勇芯 ChipletRing 原生蓝牙依赖。两端封装版本均为 1.0.0。版本标签区分平台，便于各端独立升级和回滚。

| 平台 | 封装版本 | 厂商原版 | 依赖 |
| --- | --- | --- | --- |
| Android | v1.0.0 | ChipletRing 1.8.7 | JitPack `com.github.ChenZhenChun:yongxin-ring-native-sdk:v1.0.0` |
| iOS | ios-v1.0.0 | BCLRingSDK 1.2.20 | CocoaPods `OSYongxinRingSDK` 1.0.0 |

## iOS

```ruby
platform :ios, '13.0'
use_frameworks!
pod 'OSYongxinRingSDK', :git => 'https://github.com/ChenZhenChun/yongxin-ring-native-sdk.git', :tag => 'ios-v1.0.0'
```

Swift 代码通过 `import BCLRingSDK` 使用厂商模块。XCFramework 保留原厂真机 arm64、模拟器 arm64 和 x86_64 切片、签名及隐私清单。Podspec 按厂商示例的锁文件声明公开 Swift 接口所需的模块。宿主需提供蓝牙用途说明。不要同时把同名框架手动复制进应用。

## Android

通过 JitPack 仓库 https://jitpack.io 引用。原始 AAR 保存在 android 目录。发布时仅替换 AndroidManifest.xml，保留 BLE 前台服务并限制为应用内访问，去除演示应用属性、存储权限和未使用的组件。未启用厂商云服务、OTA 或 NFC。

Android SDK 最低 API 24。宿主应用负责申请扫描与连接权限。保留原版 libblelibrary.so 和 JNI 类名。使用 JDK 17 运行 `./gradlew clean publishToMavenLocal` 可验证本地制品。

## 校验与升级

运行 `shasum -a 256 -c SHA256SUMS` 校验 Android AAR 和 iOS 两个切片的可执行文件。厂商二进制的权利归原权利人所有，仓库许可证仅适用于封装代码。升级时核对原版文件与依赖并发布新标签，不覆盖已发布的标签。
