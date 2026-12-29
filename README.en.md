<div align="center">

[![中文版](https://img.shields.io/badge/中文版-README.md-lightgrey?style=for-the-badge)](README.md)
[![English](https://img.shields.io/badge/English-Current-2ea44f?style=for-the-badge)](README.en.md)

# Cursor-Zenya

iPad-inspired cursor, now on Windows.

**Bringing the iPadOS 26 cursor style to Windows.**

Tailless Modern Style · Rounded Shape · Soft Cool Blue Gradient

Designed for the rounded UI of Windows 11, with the hotspot fine-tuned to 5,5 — balancing visual design with pointer accuracy.

⚠️ Enabling Windows **Mouse Pointer Shadow** is recommended, so the light cursor stays clear against light backgrounds.

<img src="assets/preview.jpg" alt="Cursor-Zenya preview" width="720">

</div>

## Background

Bringing the iPadOS 26 cursor style to Windows.

The updated cursor introduced with iPadOS 26, alongside Liquid Glass, caught my attention.

Compared with the traditional arrow pointer, the new design feels softer and more refined. Its simplified silhouette removes the conventional arrow tail, creating a rounded shape that fits naturally into today's modern, corner-rounded interfaces.

I've been using my own tailless cursor designs for quite some time, so my first thought was: this style would look great on Windows, too.

With Windows 11 also moving towards a softer, more rounded UI, I decided to bring this iPad-inspired cursor aesthetic to Windows.

And that's how Cursor-Zenya came to be.

## Design Highlights

- **Tailless Silhouette** — A simplified arrow shape that retains familiar pointer recognition while offering a cleaner appearance.
- **Rounded Geometry** — Generous rounded corners for a softer, more modern look.
- **Soft Cool Blue Gradient** — A clean white base with a subtle cool-blue gradient.
- **Optimized Hotspot** — Fine-tuned to position 5,5, balancing visual design with pointer accuracy.
- **Windows Compatibility** — Designed to complement the Windows 11 UI and cover commonly used cursor states.

The current version focuses on a clean gradient appearance and does not include Liquid Glass effects yet.

## Installation

<div align="center">
<img src="assets/install-guide.jpg" alt="Installation and setup guide" width="720">
</div>

1. **Download and install**: download the [latest Release package](https://github.com/Versahein/Cursor-Zenya/releases/latest), unzip it, and double-click `双击安装.cmd` to install and apply the cursor set automatically (your current settings are backed up on first install; only the current user is modified, no admin rights needed).
2. **Enable pointer shadow (required)**: this is a light-colored cursor set, so please enable **Mouse Pointer Shadow**, otherwise it may be hard to see on light backgrounds. Path: Settings → Bluetooth & devices → Mouse → Additional mouse settings → Pointers → Enable pointer shadow.
3. **Manual customization (optional)**: you can also pick the .cur / .ani files in `Cursors/` one by one via Settings → Personalization → Themes → Mouse cursor. On older Windows (Win7/Win10), the path is similar: Control Panel → Appearance and Personalization → Mouse → Pointers → Customize.

## Restore

- **Restore previous settings** (`双击还原.cmd`): bring back the cursor settings saved before installation; the backup is deleted after restoring.
- **Reset to Windows default** (`恢复Windows默认光标.cmd`): force-restore the standard Windows cursors without deleting the pre-install backup. This is different from restoring your previous settings.

## Compatibility

Made for Windows 10 / Windows 11, covering common pointer states including normal, text, link, busy, working in background, and directional resize. Cursor assets are provided in .cur and .ani formats for further manual customization in system settings.

## Recommended Setting

As this cursor set uses a predominantly light color palette, enabling Windows Mouse Pointer Shadow is recommended. It helps the cursor remain more visible, especially against light-colored backgrounds.

## Can I use it on Mac?

macOS's built-in customization only lets you adjust pointer size, fill color, and outline color, so this cursor set can't be installed on Mac with one click like on Windows.

However, if you're on macOS 15 Sequoia or later, you can use the third-party app [MaCursor](https://github.com/sdpong/MaCursor) to replace cursors: import the .cur files from the package into MaCursor one by one. See this post for what it looks like: [Windows换光标火了，Mac终于有了](https://xhslink.cn/o/8OubgKiePuF) (Xiaohongshu).

⚠️ The author hasn't personally tested this method yet, so full compatibility of every cursor isn't guaranteed. Feedback is welcome.

## Copyright

© The author of Cursor-Zenya. All rights reserved. This repository is publicly visible but is **not** open source, and no open-source license is granted. Copying, redistribution, or commercial use without permission is not allowed.
