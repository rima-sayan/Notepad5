# Notepad4 and matepath

Notepad4 (Notepad2⨯2, Notepad2++) is a light-weight Scintilla based text editor for Windows with syntax highlighting, code folding, auto-completion and API list for many programming languages and documents, it's based on (rewritten in modern C++) Florian's [Notepad2](https://www.flos-freeware.ch/notepad2.html) and XhmikosR's [Notepad2-mod](https://xhmikosr.github.io/notepad2-mod/). matepath is a file browser plugin and based on (rewritten in modern C++) Florian's [metapath](https://www.flos-freeware.ch/archive.html).

[![License](https://img.shields.io/badge/License-BSD%203--Clause-blue.svg)](License.txt) [![Latest release](https://img.shields.io/github/release/zufuliu/notepad4.svg)](https://github.com/zufuliu/notepad4/releases) [![Downloads](https://img.shields.io/github/downloads/zufuliu/notepad4/total.svg)](https://github.com/zufuliu/notepad4/releases)

## Binaries
Latest development builds (artifacts in Release configuration for each compiler and platform) are available on [GitHub Actions](https://github.com/zufuliu/notepad4/actions) and [AppVeyor](https://ci.appveyor.com/project/zufuliu/notepad4). Or you can build from source, see [Wiki](https://github.com/zufuliu/notepad4/wiki/Build-Notepad4).

| GitHub Actions (MSVC, Clang, GCC) | AppVeyor (MSVC, Clang) |
| --------------- | -------- |
| [![Build status](https://github.com/zufuliu/notepad4/workflows/CI/badge.svg)](https://github.com/zufuliu/notepad4/actions) | [![Build status](https://ci.appveyor.com/api/projects/status/github/zufuliu/notepad4?branch=main&svg=true)](https://ci.appveyor.com/project/zufuliu/notepad4) |

## [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots)
![v24.07 HD](https://raw.githubusercontent.com/wiki/zufuliu/notepad4/screenshots/v24.07HD.png)

## Changes compared to [Notepad2](https://www.flos-freeware.ch/notepad2.html) or [Notepad2-mod](https://xhmikosr.github.io/notepad2-mod/):

* Support for bookmarks
* Option to mark all occurrences of a word or selection, and show matched count
* [Enhanced auto-completion for words and functions](https://github.com/zufuliu/notepad4/wiki/Auto-Completion-in-Notepad4)
* [Context-based auto-completion for some words](https://github.com/zufuliu/notepad4/wiki/Auto-Completion-in-Notepad4#context-based-auto-completion)
* [Enhanced auto indentation](https://github.com/zufuliu/notepad4/wiki/Auto-Completion-in-Notepad4#auto-indent-text)
* [Auto completion for braces, brackets and quotes](https://github.com/zufuliu/notepad4/wiki/Auto-Completion-in-Notepad4#auto-insert-text)
* [Color preview via CallTip and click CallTip to open color dialog](https://github.com/zufuliu/notepad4/wiki/CallTip)
* Support Base64 encoding and decoding
* Syntax highlighting, code folding and API list for (see built-in [file extension list](doc/FileExt.txt)):
	* Plain Text
	* [ABAQUS](tools/lang/ABAQUS.inp)
	* [ActionScript](tools/lang/ActionScript.as) for ActionScript 3 and 4.
	* Android Smali, [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#android-smali)
		* [javap](https://docs.oracle.com/en/java/javase/17/docs/specs/man/javap.html)
		* [Jasmin](https://jasmin.sourceforge.net/)
	* ANSI Art
	* [ANSYS](tools/lang/APDL.cdb) Parametric Design Language
	* Assembler, [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#assembler)
		* MASM
		* GNU Assembler
		* [NASM](https://nasm.us/)
	* [Asymptote Vector Graphics Language](tools/lang/Asymptote.asy), up to Asymptote 2.70.
	* [AutoHotkey_L](tools/lang/AutoHotkey_L.ahk) and [AutoHotkey_H](tools/lang/AutoHotkey_H.ahk) Script, up to v2.
	* [AutoIt3](tools/lang/AutoIt3.au3) Script, up to 3.3.16.
	* [AviSynth Script](tools/lang/AviSynth.avs), up to AviSynth 2.6, AviSynth+ 3.6, GScript 1.1.
	* [AWK](tools/lang/Awk.awk), up to GNU AWK 5.3.
	* [Batch Script](tools/lang/Batch.bat), [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#batch)
	* [blockdiag](tools/lang/blockdiag.diag), seqdiag, actdiag and nwdiag
	* [C#](tools/lang/CSharp.cs), up to C# 14.0. [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#c)
		* [Vala](https://wiki.gnome.org/Projects/Vala) 0.54
	* C/C++, [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#cc)
		* Objective-C/C++, [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#objective-cc)
		* [C Standard Library](tools/lang/C.c), up to C23.
		* [C++ STL](tools/lang/CPP.cpp), up to C++23.
	* [Cangjie (仓颉)](tools/lang/Cangjie.cj), up to Cangjie 2025.
	* [CSS Style Sheet](tools/lang/CSS.css), up to October 2026.
		* [SCSS Style Sheet](tools/lang/SCSS.scss), up to Dart Sass 1.50.
		* [Less Style Sheet](tools/lang/Less.less), up to Less 4.1.
		* [HSS Style Sheet](tools/lang/HSS.hss)
	* [CMake](tools/lang/CMake.cmake), up to CMake 3.29. [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#cmake)
	* [CoffeeScript](tools/lang/CoffeeScript.coffee), CoffeeScript 2.7.
	* Common Intermediate Language
	* Configuration / Properties File
		* Apache Configuration File
	* [CSV File](https://www.rfc-editor.org/rfc/rfc4180)
	* [D](tools/lang/D.d), up to D language 2.0.
	* [Dart](tools/lang/Dart.dart), up to Dart 3.11.
	* Diff/Patch File
	* [Elixir](tools/lang/Elixir.ex), up to Elixir 1.19.
	* [Erlang](tools/lang/Erlang.erl), up to Erlang/OTP 28.4.
	* [F#](tools/lang/FSharp.fs), up to F# 10.0.
	* [Fortran](tools/lang/Fortran.f), up to Fortran 2023.
	* [GN Build](tools/lang/GN.gn), up to GN 2019-03-13.
	* [Go](tools/lang/Go.go), up to Go 1.26.
		* [Go+ (GoPlus)](https://goplus.org/) and the Q language
	* [Gradle](tools/lang/Gradle.gradle), up to Gradle 8.3, [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#gradle)
	* [GraphViz Dot](tools/lang/GraphViz.dot), up to GraphViz 2.49, [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#graphviz)
	* [Groovy](tools/lang/Groovy.groovy), up to Groovy 5.0.
	* [Haskell](tools/lang/Haskell.hs), up to GHC 9.6.
	* [Haxe](tools/lang/Haxe.hx), up to Haxe 4.3.
	* [HTML](tools/lang/html.html), up to [WHATWG](https://html.spec.whatwg.org/multipage/) October 2026. [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#html)
		* ASP
		* ASP.NET
		* JSP and JSP XML Syntax
		* PHP
	* INI Configuration File
	* [Inno Setup](tools/lang/InnoSetup.iss), up to Inno Setup 6.2.
	* [Boost Jam](tools/lang/Jamfile.jam), up to Jam 4.4.
	* [Java](tools/lang/Java.java), up to Java 25. [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#java)
		* [BeanShell](https://github.com/beanshell/beanshell)
	* [JavaScript](tools/lang/JavaScript.js), up to ECMAScript 2026 with [JSX](https://facebook.github.io/jsx/) and [Web APIs](https://developer.mozilla.org/en-US/docs/Web/API).
	* [JSON](https://www.json.org) and [JSON5](https://json5.org/) Document
	* [Julia Script](tools/lang/Julia.jl), up to Julia 1.9. [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#julia)
	* [Kotlin](tools/lang/Kotlin.kt), up to Kotlin 2.3.
	* [LaTeX](tools/lang/LaTeX.tex)
	* Lisp Script (Common Lisp, Clojure, Scheme, etc.)
	* [LLVM IR](tools/lang/LLVM.ll), up to LLVM 21.
		* [MLIR](tools/lang/MLIR.mlir)
	* [Lua Script](tools/lang/Lua.lua), up to Lua 5.5.
	* Makefile, [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#makefile)
		* nmake
		* gmake
		* Borland bmake
		* qmake
		* ninja
	* Markdown, up to [CommonMark](https://spec.commonmark.org/) 0.31, with following extensions:
		* [GitHub Flavored Markdown](https://github.github.com/gfm/)
		* [GitLab Flavored Markdown](https://docs.gitlab.com/ee/user/markdown.html)
		* [Pandoc’s Markdown](https://pandoc.org/MANUAL.html#pandocs-markdown)
	* [Mathematica](tools/lang/Mathematica.nb) and [WolframScript](https://www.wolfram.com/wolframscript/)
	* MATLAB, [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#matlab-octave)
		* Octave
		* Scilab
		* Gnuplot
	* [Nim Script](tools/lang/Nim.nim), up to Nim 2.2.
	* [Nullsoft Scriptable Install System](tools/lang/NSIS.nsi), up to NSIS 3.09.
	* [OCaml](tools/lang/OCaml.ml), up to OCaml 5.0.
	* Pascal, Delphi
	* [Perl](tools/lang/Perl.pl), up to Perl 5.42. [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#perl)
	* [PowerBuilder](tools/lang/PowerBuilder.srf), up to PowerBuilder 2025.
	* [PowerShell](tools/lang/PowerShell.ps1), up to PowerShell 7.2.
	* [Python](tools/lang/Python.py), up to Python 3.15. [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#python)
	* [PHP Script](tools/lang/PHP.php), up to PHP 8.5. [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#php)
	* Windows Rescouce Script
	* [R](tools/lang/R.r), up to R 4.2.
	* [REBOL](tools/lang/Rebol.r) 3 and [Red](tools/lang/Red.red)
	* [Ruby](tools/lang/Ruby.rb), up to Ruby 4.1 [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#ruby)
	* [Rust](tools/lang/Rust.rs), up to Rust 1.91. [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#rust)
	* [SAS](tools/lang/SAS.sas), up to SAS Viya 2024.06.
	* [Scala](tools/lang/Scala.scala), up to Scala 3.2.
	* Shell Script
		* [Bash](tools/lang/Bash.sh) likes (sh, bash, dash, ash, zsh, ksh), up to Bash 5.3. [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#shell-script)
		* [C Shell](tools/lang/CShell.csh) (csh, tcsh), up to tcsh 6.24.
		* [M4 Macro](https://www.gnu.org/software/m4/) and [Autoconf](https://www.gnu.org/software/autoconf/)
	* SQL Query
		* [SQL Standard](tools/lang/SQL.sql), up to SQL:2016.
		* [MySQL](tools/lang/MySQL.sql), up to MySQL 8.0, MariaDB 10.9.
		* [SQLite3](tools/lang/SQLite3.sql), up to 3.44.
		* [PostgreSQL](tools/lang/PostgreSQL.sql), PostgreSQL 14.
		* [Transact-SQL](tools/lang/Transact-SQL.sql), SQL Server 2019.
		* [Oracle](tools/lang/Oracle.sql), Oracle 20, incomplete.
	* [Swift](tools/lang/Swift.swift), up to Swift 6.2.
	* TCL, [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#tcl)
	* [Texinfo](tools/lang/Texinfo.texi), up to Texinfo 7.3.
	* [TOML File](https://toml.io/)
	* [TypeScript](tools/lang/TypeScript.ts), up to TypeScript 7.0.
	* [Typst](tools/lang/Typst.typ), up to Typst 0.14.
	* Visual Basic, [VB.NET](tools/lang/VB.NET.vb), [VB 6.0 and VBA](tools/lang/VBA.bas)
	* [VBScript](tools/lang/VBScript.vbs)
	* [VHDL](tools/lang/VHDL.vhdl), up to VHDL 2019.
	* Verilog HDL, up to [Verilog](tools/lang/Verilog.v) 2005 and [SystemVerilog](tools/lang/SystemVerilog.sv) 2017.
	* [Vim Script](tools/lang/Vim.vim)
	* [WebAssembly](https://github.com/WebAssembly/wabt/blob/main/src/lexer-keywords.txt), up to wabt 1.0.
	* [WinHex Script](tools/lang/WinHex.whs) and template, up to WinHex 20.9.
	* [XML Document](tools/lang/XML.xml), [Screenshots](https://github.com/zufuliu/notepad4/wiki/Screenshots#xml)
		* [XML Schema](https://www.w3.org/XML/Schema)
		* [XML Stylesheet](https://www.w3.org/Style/XSL/)
		* SGML and DTD
		* Apple Property List
		* [SVG](https://www.w3.org/TR/SVG2/)
	* [YAML Document](https://yaml.org/)
	* [Zig](tools/lang/Zig.zig), up to Zig 0.13.
	* Many Others
* Toggle fold for specific level, shortcuts: <kbd>Alt</kbd>+<kbd>Number</kbd>
* Toggle fold for current block without scrolling back to the block start line, shortcut: <kbd>Alt</kbd>+<kbd>C</kbd>, or context menu "Toggle Fold"
* Improved support for Chinese, Japanese and Korean: inline mode IME, word wrapping, word selection, case conversions, etc.
* Insert new GUID and current timestamps
* Number conversion between decimal, hexadecimal, octal and binary
* Display caret location and length of selected text in count of characters
* Improved regex support with [Boost regex library](https://www.boost.org/doc/libs/release/libs/regex/doc/html/boost_regex/syntax/perl_syntax.html)
* Improved support for NFO ANSI art
* Support various [Windows system integration](https://github.com/zufuliu/notepad4/wiki/System-Integration)
* Support high DPI display with HD version
* Support [dark mode UI](https://github.com/ozone10/win32-darkmodelib) on Windows 10 and later system
* Support rendering using Direct2D DirectWrite, and switch between GDI and Direct2D
* Support font ligature with font like [FiraCode](https://github.com/tonsky/FiraCode) in Direct2D mode
* Support color font (Windows 8.1 and above) in Direct2D mode, useful to display color [Emoji](https://unicode.org/emoji/charts/full-emoji-list.html) 😊 and others
* Experimental support for RTL layout (GDI) and bidirectional (Direct2D), useful for Arabic and Hebrew
* Support using fractional font size
* Support full screen mode
* Support compress & pretty for CSS, JavaScript, JSON and JSON5
* Support copy as RTF
* Support evaluate expression
* Support text transliteration
* Support URL highlighting
* Support drag and drop file from Visual Studio, Android Studio, IntelliJ IDEA, etc.
* Other various major or minor changes and tweaks

## Supported Operating Systems:
* Windows Vista, 7, 8, 8.1, 10 and 11, both 32-bit and 64-bit
* Windows Server 2008, 2012, 2016, 2019, 2022 and 2025, both 32-bit and 64-bit
* Windows 10 and 11 on ARM64
* Windows XP, Windows Server 2003 and Windows 8/8.1 on ARM32 (Windows RT) using [v25.06r5696](https://github.com/zufuliu/notepad4/releases/tag/v25.06r5696)
* Other systems using [Wine](https://www.winehq.org/)

## Contributors:
* [XhmikosR](https://xhmikosr.github.io/notepad2-mod/)
* [Kai Liu](https://code.kliu.org/misc/notepad2/)
* [RL Vision](https://www.rlvision.com/notepad2/about.asp)
* Aleksandar Lekov
* Bruno Barbieri
* Homam
* Everyone else on [GitHub](https://github.com/zufuliu/notepad4/graphs/contributors) and on Notepad2-mod's [Contributor List](https://github.com/XhmikosR/notepad2-mod/graphs/contributors)

## More information:
* [Florian's Notepad2 website](https://www.flos-freeware.ch/notepad2.html)
* [XhmikosR's Notepad2-mod website](https://xhmikosr.github.io/notepad2-mod/)
* [Scintilla's website](https://www.scintilla.org/)
* [Build Notepad4 and matepath](https://github.com/zufuliu/notepad4/wiki/Build-Notepad4)
* [Localization](https://github.com/zufuliu/notepad4/wiki/Localization)
	* [Deutsch](https://github.com/zufuliu/notepad4/tree/main/locale/de) by [@xelsios](https://github.com/xelsios)
	* [French](https://github.com/zufuliu/notepad4/tree/main/locale/fr) by [@VoilierBleu](https://github.com/VoilierBleu)
	* [Italiano](https://github.com/zufuliu/notepad4/tree/main/locale/it) by [@Matteo-Nigro](https://github.com/Matteo-Nigro)
	* [Polish](https://github.com/zufuliu/notepad4/tree/main/locale/pl) by [@kbabol](https://github.com/kbabol) and [@miroslaw-zylewicz](https://github.com/miroslaw-zylewicz)
	* [Português (Brasil)](https://github.com/zufuliu/notepad4/tree/main/locale/pt-BR) by [@MrDaveun](https://github.com/MrDaveun)
	* [Русский](https://github.com/zufuliu/notepad4/tree/main/locale/ru) by [@tretdm](https://github.com/tretdm) and [@Dimmitrius](https://github.com/Dimmitrius)
	* [日本語](https://github.com/zufuliu/notepad4/tree/main/locale/ja) by [@maboroshin](https://github.com/maboroshin)
	* [中文 (繁體)](https://github.com/zufuliu/notepad4/tree/main/locale/zh-Hant)
	* [中文 (简体)](https://github.com/zufuliu/notepad4/tree/main/locale/zh-Hans)
	* [한국어](https://github.com/zufuliu/notepad4/tree/main/locale/ko) by [@VenusGirl](https://github.com/VenusGirl)
	* [한국어](https://teus.me/Notepad4) by [@bluenlive](https://github.com/bluenlive)
* [Notepad4 Wiki](https://github.com/zufuliu/notepad4/wiki)

---

## 本仓库说明（yuan71058/notepad4）

上游项目：[zufuliu/notepad4](https://github.com/zufuliu/notepad4)（BSD 3-Clause）。
本仓库为个人维护的中文增强分支，在上游代码基础上做了以下修改并自行用 MinGW 构建 64 位版本。

### 修改内容

1. **简体中文版构建（standalone，非卫星 DLL）**
   - 上游默认走 `NP2_ENABLE_APP_LOCALIZATION_DLL=1`（运行时加载 `Notepad4.zh-Hans.dll` 资源 DLL）。
   - 本分支支持把 `locale/zh-Hans/*.rc` 直接编进 exe：将 `src/config.h`、`matepath/src/config.h` 的
     `NP2_ENABLE_APP_LOCALIZATION_DLL` 设为 `0`，并用 `locale/zh-Hans/Notepad4.rc`、`locale/zh-Hans/matepath.rc`
     覆盖 `src/Notepad4.rc`、`matepath/src/matepath.rc`（需修正 rc 内的相对 include 与资源路径）。
   - 产物为单文件中文 exe，无需额外 DLL，便于绿色分发。

2. **暗色主题编辑区背景修复**
   - 问题：`样式主题` 选「暗色」后，窗口/菜单已变暗，但编辑区背景仍是亮色。
   - 原因：暗色界面由 `src/DarkMode.cpp` 的 uxtheme 私有 API 实现，而编辑区配色由样式系统从
     `Notepad4 DarkTheme.ini` 读取；该 ini 缺失或只有字体行时，`[Styles] StyleTheme=1`
     找不到 `back:#1E1E1E` 等背景色，回落到默认亮色。
   - 处理：补齐完整的 `Notepad4 DarkTheme.ini`（源自 `doc/Notepad4 DarkTheme.ini`，UTF-16LE + BOM），
     并在便携版目录与 `%LOCALAPPDATA%\Notepad4` 两处同时部署。

3. **暗色模式下工具栏图标看不清的修复**
   - 问题：暗色主题下工具栏图标几乎不可辨识。
   - 原因：`res/Toolbar{16,24,32,40,48}.bmp` 是为浅色背景绘制的 32bpp 位图，线稿是 33/66/89 的深灰，
     填充接近 233 的白色；放在 `RGB(0x2D,0x2D,0x2D)` 的暗色工具栏上，深灰线条与背景几乎同色，
     只剩白色填充发亮，图形结构丢失。`src/Helpers.cpp` 里虽有 `MakeDarkModeBitmap()`，但全项目没有调用点，
     `src/Notepad4.cpp` 的 `CreateBars()` 直接把原图塞进 `ImageList`。
   - 处理：
     - `MakeDarkModeBitmap()` 改为对无彩色像素做真正的亮度反相（`v → 255 - v`），彩色图标原样保留，
       alpha 通道不动以保留抗锯齿边缘；这样 33 的线条变成 222 的亮线，233 的填充沉入背景。
       （上游原实现把所有灰阶归一化到约 112，会退化成没有细节的灰色剪影。）
     - 在 `CreateBars()` 中当 `DarkMode_IsActive()` 为真时先调用它，再执行 DPI 缩放：
       `ResizeImageForDPI()` 在非 100% 缩放时返回的是普通 DDB（`bmBits` 为空），
       而该函数只处理 DIB 段，所以必须在缩放之前转换。
     - 该修复同时覆盖启动加载与运行时切换主题
       （`Style_OnStyleThemeChanged` → `RecreateBars` → `CreateBars`）。
   - 覆盖范围（四处调用点，主程序与 matepath 同步处理）：
     - `src/Notepad4.cpp` 的 `CreateBars()`：主窗口工具栏；
     - `src/Helpers.cpp` 的 `MakeBitmapButton()`：主程序对话框里的位图按钮；
     - `matepath/src/matepath.cpp` 的 `CreateBars()`：matepath 工具栏；
     - `matepath/src/Helpers.cpp`：`MakeDarkModeBitmap()` 实现 + `MakeBitmapButton()` 调用。
     `matepath` 侧原先没有该函数，现补齐 `matepath/src/Helpers.h` 声明与实现，逻辑与主程序一致。

4. **暗色配色整体调浅**
   - 原配色偏黑（编辑器背景 `#1E1E1E`、窗口/工具栏 `#2D2D2D`），长时间使用对比过硬。
   - 中性背景统一提亮约 11 级：`DarkColor_BackgroundColor` 0x2D→0x38、`CtrlBackground` 0x38→0x43、
     `HotBackground` 0x45→0x50、`DlgBackground` 0x25→0x30、`ViewBackground` 0x1E→0x29、
     `GridLines` 0x3C→0x47；文字色同步提亮（0xD4→0xDE）。
   - 主题 ini 里所有 `back:#xxxxxx` 按同一偏移提亮（如 `#1E1E1E`→`#292929`、`#303030`→`#3B3B3B`、
     `#404030`→`#4B4B3B`、`#0F405D`→`#1A4B68`），高亮色 `#FFFF00`/`#FFC000`/`#00FF00` 保持不变。
   - 只改 ini 时无需重新编译；改 `src/DarkMode.cpp` 需重编。
5. **暗色主题内嵌进 exe，不再依赖外部主题文件**
   - 问题：`Notepad4 DarkTheme.ini` 缺失、只有字体行，或（英文版）`Notepad4.ini` 里没有 `StyleTheme` 时，
     主题会跟随系统设置，系统为浅色就得到亮背景——这就是「英文版背景不是暗色」的原因。
   - 处理：
     - 把 `doc/Notepad4 DarkTheme.ini`（UTF-16LE）以 `RCDATA`（`IDR_DARKTHEME_INI` = 200）编进 exe：
       `src/Notepad4.rc` 与 `locale/zh-Hans/Notepad4.rc` 各加一行
       `IDR_DARKTHEME_INI RCDATA "..\doc\Notepad4 DarkTheme.ini"`（`src/resource.h` 里定义 ID）。
     - `src/Styles.cpp` 新增 `GetEmbeddedThemeText` / `FindEmbeddedSection` / `GetEmbeddedThemeSection` /
       `GetEmbeddedThemeString` / `LoadThemeSection` / `LoadThemeString`，替换三处
       `GetPrivateProfileSection` / `GetPrivateProfileString(..., themePath)` 调用：
       暗色主题文件不存在、或其中没有该区段时，直接从内嵌资源按 `[区段]` 解析出 `key=value` 行，
       返回格式与 `GetPrivateProfileSection` 一致（`key=value\0key=value\0\0`）。
     - `[Styles] StyleTheme` 默认值由 `StyleTheme_AppDefault`（跟随系统）改为 `StyleTheme_Dark`，
       主程序 `src/Styles.cpp` 与 `matepath/src/matepath.cpp` 同步。
   - 结果：英文版与中文版开箱即暗色，目录里只需要 `Notepad4.exe` 一个文件；外部
     `Notepad4 DarkTheme.ini` 仍可保留用于自定义配色（存在且含该区段时优先于内嵌主题）。

### 构建方法（MinGW-w64 / GCC）

```bat
set PATH=E:\path\mingw64\bin;E:\path\msys64\usr\bin;%PATH%
cd build\mingw
mingw32-make TRIPLET=x86_64-w64-mingw32 LTO=1 -r -j%NUMBER_OF_PROCESSORS%
```

产物位置：

| 版本 | 输出 |
| --- | --- |
| 英文 | `build\bin\Release_x64\Notepad4.exe`、`matepath.exe` |
| 简体中文 | `build\bin\Release_x64_zh-Hans\Notepad4.exe`、`matepath.exe` |

MSVC 构建可继续使用上游的 `build\VisualStudio\build.bat`（需安装 Visual Studio 2022 与 vswhere）。

### 许可

沿用上游 BSD 3-Clause，详见 [License.txt](License.txt)。上游版权归 zufuliu 及各贡献者所有。
