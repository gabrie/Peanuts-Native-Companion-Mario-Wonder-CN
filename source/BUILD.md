# 构建说明（对应源码）

本目录是发布包 `010015100B514000-SuperMarioWonderDS-1.2.1-cn-liteplus.dsmod.zip` 中两个
`010015100B514000.so`（android-arm64-v8a / linux-x86_64）的对应源码，按 GPL-3.0 提供。

## 上游与版本

- 模块源码基于 igawa6 的 eden-duo-companions，基线提交 `62d32c8`（GPL-3.0）
- DSMod 接口头文件与 bc_decoder 取自 Eden Duo，基线提交 `8c28fd5`（GPL-3.0），见 `eden/`
- zstd 解压代码取自 Eden CPM 缓存中的 zstd 1.5.7（解码部分），协议见 `third_party/zstd/LICENSE`
- `native/modules/third_party/stb_truetype.h` 为 stb_truetype（public domain / MIT 双协议，声明在文件内）

## 本汉化修改的文件

相对上游基线，本仓库修改了以下文件（其余文件与上游一致）：

- `native/modules/010015100B514000.cpp`：界面字符串汉化（关卡、主区域、子区域等）
- `native/modules/wonder_font.h` / `wonder_font.cpp`：字体改为优先读取游戏 CNzh 字体的
  `FZRuiZHK_Cu`（.bfttf），字形图集码点上限扩展到 0x9FFF 并纳入 CJK 字集
- `native/modules/wonder_catalog.h`：课程目录默认语言改为 CNzh（课程名、世界名读官方中文文本）
- `native/modules/wonder_glyphs.cpp`：字形集补充中文界面字形
- `native/modules/wonder_cjk_codepoints.h`（新增）：512 个 CJK 码点表，由游戏 CNzh 文本与界面标签生成

`native/modules/CMakeLists.txt` 为上游原文未修改；完整源码已收录于 `source/native/`、`source/tools/`、`source/packages/SuperMarioWonder/`、`source/docs/`。

## 构建模块

环境：Android NDK 28.2.13676358、CMake + Ninja、C++20。

```bash
cmake -S native/modules -B build-native-android -G Ninja \
  -DEDEN_SOURCE_ROOT=<eden-duo 检出目录> \
  -DCMAKE_TOOLCHAIN_FILE="<NDK>/build/cmake/android.toolchain.cmake" \
  -DANDROID_ABI=arm64-v8a -DANDROID_PLATFORM=android-24 -DANDROID_STL=c++_static \
  -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DEDEN_ACNH_BUILD_DIAGNOSTICS=OFF
cmake --build build-native-android --parallel 4 --target dsmod-wonder
```

`cn-build.sh` 是实际使用的构建脚本（路径为本机路径，按需调整）。
Linux x86_64 版用同一 CMake 工程去掉 Android 工具链参数构建。
构建需要 Eden Duo 检出（提供 `src/core/mods` 头文件、`externals/bc_decoder` 与 CPM 缓存中的 zstd），
本仓库 `eden/` 与 `third_party/zstd/` 已收录构建实际用到的那部分。

## manifest

发布包内的 `dualscreen/manifest.json` 由上游 `tools/wonder/gen_manifest.py` 生成的英文 manifest
改编：界面字符串汉化、课程名与世界名取自游戏官方 CNzh 文本、画布由 1240×1080 适配为
1280×960（元素居中、背景拉伸满屏）。最终版 manifest 原样收录于本目录 `manifest.json`。

## 打包

将 `package.json`、`dualscreen/manifest.json`、`dualscreen/wonder_font.txt`（内容为
`FZRuiZHK_Cu:30`）、两个平台的 `010015100B514000.so` 及数据 json 按发布包内目录结构打成 zip，
即得到 `.dsmod.zip`。包内不含任何游戏资源：美术、字体与文本均在运行时从玩家自己的游戏本体读取。

# 构建说明（完整源码）

本仓库 `source/` 是完整可编译源码：`native/`、`tools/`、`packages/SuperMarioWonder/`、`docs/`
（上游 igawa6/eden-duo-companions 基线 `62d32c8` 加本汉化/适配改动）。
只收源码，不收编译过程文件（`.gitignore` 挡构建产物）。
Ubuntu 本地文件夹与本仓库 main 一致（remote 指向本仓库，工作区干净）。

## 构建模块（仓库根目录执行）

环境：Android NDK 28.2.13676358、CMake + Ninja、C++20；
`EDEN_SOURCE_ROOT` 指向 Eden Duo 检出（Ubuntu 上为 `/opt/peanuts-work/eden-sdk`，
提供 DSMod 接口头文件、bc_decoder 与 CPM 缓存）。

```bash
export PATH=/opt/bananative-env/bin:$PATH
cmake -S source/native/modules -B build-native-android -G Ninja \
  -DEDEN_SOURCE_ROOT=/opt/peanuts-work/eden-sdk \
  -DCMAKE_TOOLCHAIN_FILE=/opt/peanuts-work/android-sdk/ndk/28.2.13676358/build/cmake/android.toolchain.cmake \
  -DANDROID_ABI=arm64-v8a -DANDROID_PLATFORM=android-24 -DANDROID_STL=c++_static \
  -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DEDEN_ACNH_BUILD_DIAGNOSTICS=OFF
cmake --build build-native-android --parallel 4 --target dsmod-wonder
# 产物 build-native-android/010015100B514000.so
```
