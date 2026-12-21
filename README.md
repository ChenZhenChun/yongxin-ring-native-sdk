# yongxin-ring-native-sdk

勇芯 ChipletRing Android 1.8.7 的本地 BLE 接入包，供 uts-yongxin-ring-sdk 使用。

通过 JitPack 仓库 https://jitpack.io 引用 `com.github.ChenZhenChun:yongxin-ring-native-sdk:v1.0.0`。

- 原始 AAR 保存在 android 目录，校验值见 SHA256SUMS。厂商二进制的权利归原权利人所有，仓库许可证仅适用于封装代码。
- 发布时仅替换 AndroidManifest.xml，保留 BLE 前台服务并限制为应用内访问，去除演示应用属性、存储权限和未使用的组件。未启用厂商云服务、OTA 或 NFC。
- Android SDK 最低 API 24。宿主应用负责申请扫描与连接权限。保留原版 libblelibrary.so 和 JNI 类名。
- 使用 JDK 17 运行 `./gradlew clean publishToMavenLocal` 可验证本地制品。升级时须核对原始 AAR 和清单，发布新标签。
