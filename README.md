# BiKazumi

自用的 AI 修改版 Kazumi —— 利用 Gemini 修改了 [Kazumi](https://github.com/Predidit/Kazumi)，主要对 **32 位 `armeabi-v7a` 安卓电视（Google TV / Android TV）** 进行遥控器与界面适配，可直接从 [Releases](https://github.com/Octahedron-BB/BiKazumi/releases) 下载 `Kazumi_android_armv7.apk` 安装使用。

## 主要适配内容

- **32 位电视架构支持**：提供 `armeabi-v7a` Release 构建，兼容 32 位系统的 Google TV / Android TV 设备。
- **电视桌面启动图标**：补充 `LEANBACK_LAUNCHER`，可在电视桌面直接打开。
- **遥控器 D-Pad 适配**：
  - 全局高对比度焦点高亮；
  - 引导页、侧边栏、追番页、设置分类栏、滑块（Slider）、下拉菜单、配色弹窗及输入框的遥控器方向键完整导航；
  - 播放时按确认键唤出控制栏，控制栏显示期间支持方向键移动并点击按钮，隐藏期间支持左右键快进/快退。
- **独立更新通道**：应用内更新指向本仓库 Releases，配合固定签名可实现后续直接覆盖升级。

## 致谢

本项目基于开源项目 **[Predidit/Kazumi](https://github.com/Predidit/Kazumi)** 修改，感谢原作者 Predidit 及所有为 Kazumi 做出贡献的开发者。

## 许可证

遵循原项目开源协议 **[GPL-3.0 License](LICENSE)**。
