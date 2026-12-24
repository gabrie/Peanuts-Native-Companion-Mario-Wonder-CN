# Super Mario Bros. Wonder 双屏伴侣 · 中文版

Peanuts Native / Eden Duo 双屏伴侣（Dual-Screen Companion）的中文汉化版，适用于《超级马力欧兄弟 惊奇》（Super Mario Bros. Wonder）。

基于 igawa6 的 [eden-duo-companions](https://github.com/igawa6/eden-duo-companions) 修改，原始项目版权归其作者。本仓库只做汉化与双屏适配，不包含任何游戏资源：界面美术、课程名文本与中文字体均在运行时从玩家自己的游戏本体中读取。

## 版本

- 伴侣版本：1.2.1-cn-liteplus
- 对应游戏版本：1.2.1（Title ID `010015100B514000`）
- 目标设备：双屏 Android 设备，画面按 Retroid Pocket Duo Lite Plus 下屏（1280×960）适配满屏

## 汉化内容

- 课程名、世界名直接读取游戏官方中文（CNzh）文本，与游戏内名称一致
- 界面标签全部汉化（关卡、惊奇种子、10 花金币、世界地图等）
- 中文字体使用游戏自带字体渲染，无缺字

## 安装

需要先在 Peanuts Native 中用自己的游戏转储完成构建（需自备 prod.keys 与游戏本体）。

1. 先关闭游戏（伴侣不能在游戏运行时安装）
2. 打开该游戏的页面 → Dual-screen companion → Install from file
3. 选择本仓库的 `010015100B514000-SuperMarioWonderDS-1.2.1-cn-liteplus.dsmod.zip`
4. 安装完成后重新启动游戏，下屏即显示中文伴侣界面

从文件安装的伴侣会显示 "unverified"，属正常现象。

## 说明

- 本项目为非官方粉丝汉化，与任天堂无关
- 游戏本体、密钥请自行从自有设备转储
- 伴侣原始功能与问题请参考 Peanuts Native 与 eden-duo-companions 上游项目


## 完整源码（2026-12-24）

此前仓库只有成品包和部分源码记录，克隆下来编不了。现已补齐完整源码：
`source/` 下含 `native/`、`tools/`、`packages/SuperMarioWonder/`、`docs/`
（上游 igawa6/eden-duo-companions 基线 `62d32c8` 加本汉化/适配改动），
只收源码、不收编译过程文件。构建命令见 `source/BUILD.md`，
克隆后按命令可直接编译出 `010015100B514000.so`（已实测）。
Ubuntu 本地源码文件夹与本仓库 main 一致。
