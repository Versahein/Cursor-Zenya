<div align="center">

[![中文版](https://img.shields.io/badge/中文版-当前-2ea44f?style=for-the-badge)](README.md)
[![English](https://img.shields.io/badge/English-README.en.md-lightgrey?style=for-the-badge)](README.en.md)

# Cursor-Zenya

iPad 新光标，现在 Windows 也可以拥有

**把 iPadOS 26 的圆润指针风格带到 Windows。**

无尾现代风格 · 大圆角 · 浅冷蓝渐变 · 暂无液态玻璃效果

为 Win11 圆角 UI 做了适配，焦点优化至 5,5，兼顾圆角视觉和指针精准度。

⚠️ 建议开启「指针阴影」，浅色界面下效果更清晰

<img src="assets/preview.jpg" alt="Cursor-Zenya 预览" width="720">

</div>

## 项目背景

iPadOS 26 配合 Liquid Glass 一起更新的鼠标指针，让我觉得很有意思。

相比传统的 Arrow 指针，新设计去掉了箭头末端的尾部结构，整体轮廓更加圆润、简洁。放在如今越来越柔和、圆角化的界面设计中，看起来也更加协调。

我自己平时就一直在使用自制的无尾光标。所以看到 iPadOS 26 的新指针后，第一个想法就是：这样的设计风格，放到 Windows 上应该也会很好看。

刚好 Windows 11 也在持续向圆角化、现代化的 UI 风格发展，于是便有了 Cursor-Zenya——一次将 iPadOS 风格指针带到 Windows 的尝试。

## 设计特点

- **无尾现代风格**：保留传统箭头的辨识度，同时让整体轮廓更加简洁。
- **大圆角造型**：采用更加柔和、圆润的边缘，贴合现代 UI 的视觉语言。
- **浅冷蓝渐变**：以白色为主体，搭配淡淡的冷蓝色渐变，保持轻盈、干净的观感。
- **焦点位置优化**：将指针焦点调整至 5,5，兼顾外观与实际操作的精准度。
- **Windows 适配**：针对 Windows 11 的界面风格进行设计，同时兼容常见的 Windows 指针状态。

目前版本保留了简洁的渐变视觉，暂未加入 Liquid Glass 液态玻璃效果。

## 安装与设置

<div align="center">
<img src="assets/install-guide.jpg" alt="安装与设置使用指南" width="720">
</div>

1. **下载并双击安装**：下载[最新 Release 版本压缩包](https://github.com/Versahein/Cursor-Zenya/releases/latest)并解压，双击 `双击安装.cmd`，即可自动安装并替换系统指针（首次安装会备份当前指针设置，仅修改当前用户、无需管理员权限）。
2. **开启指针阴影（必须）**：本套指针为浅色设计，请开启「启用鼠标指针阴影」，否则在浅色背景上可能看不清。路径：设置 → 蓝牙和设备 → 鼠标 → 其他鼠标设置 → 指针 → 启用指针阴影。
3. **手动自定义（可选）**：也可在设置 → 个性化 → 主题 → 鼠标光标 → 自定义指针图像中，逐个浏览选择 `Cursors/` 里的 .cur / .ani 文件。旧版 Windows（Win7/Win10 等）路径类似：控制面板 → 外观和个性化 → 鼠标 → 指针 → 自定义。

## 还原

- **双击还原**（`双击还原.cmd`）：恢复安装前备份的鼠标指针设置，备份会在还原后删除。
- **恢复 Windows 默认光标**（`恢复Windows默认光标.cmd`）：强制恢复 Windows 标准光标，不删除安装前备份。这与恢复安装前设置是两种不同用途。

## 兼容性

面向 Windows 10 / Windows 11，覆盖正常选择、文本选择、链接选择、忙碌、后台工作及多种方向调整等常见指针状态。指针资源为 .cur 与 .ani 格式，也可在系统指针设置中逐个手动自定义。

## 使用建议

由于本套指针整体采用浅色设计，建议开启 Windows 的「显示鼠标指针阴影」功能，让指针在浅色背景下也能保持清晰的辨识度。

## Mac 能用吗？

Mac 系统自带的自定义功能目前只能调整指针的大小、填充色和轮廓色，所以这套光标暂时不能像 Windows 一样一键安装。

不过，如果你使用的是 macOS 15 Sequoia 或更高版本，可以使用第三方软件 [MaCursor](https://github.com/sdpong/MaCursor) 来实现光标替换：将压缩包里的 .cur 文件逐一导入 MaCursor 即可。效果可参考这篇帖子：[Windows换光标火了，Mac终于有了](https://xhslink.cn/o/8OubgKiePuF)（小红书）。

⚠️ 这套方法作者目前还没有亲自实测过，暂时无法保证所有光标都能正常适配，欢迎试用反馈。

## 版权声明

© Cursor-Zenya 作者保留所有权利。本仓库公开可见不代表开源授权，未添加任何开源许可证。未经许可，不得复制、再分发或用于商业用途。
