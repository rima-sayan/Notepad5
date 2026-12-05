# Notepad5

Windows 轻量文本编辑器，基于 [zufuliu/notepad4](https://github.com/zufuliu/notepad4) r6392（Notepad2⨯2 / Notepad2++ 血脉），
用 MinGW-w64 + GCC 构建 64 位版本。本分支在**多标签、暗色主题、编码自动识别、Windows 集成**方面做了较多增强。

- Gitee 仓库：<https://gitee.com/yuan71058/notepad5>
- GitHub 仓库：<https://github.com/yuan71058/Notepad5>
- 当前版本：**v26.12.6392**（提供 win64 与 win32 两种构建）
- 许可：BSD 3-Clause（沿用上游，见 [License.txt](License.txt)）

## 下载与安装

| 包 | 说明 |
| --- | --- |
| `Notepad5-v26.12.6392-win64-zh-Hans.zip` | 64 位，自带简体中文界面资源（推荐） |
| `Notepad5-v26.12.6392-win64-en.zip` | 64 位，纯英文，体积最小 |
| `Notepad5-v26.12.6392-win64-i18n.zip` | 64 位，11 种界面语言（de fr it ja ko pl pt-BR ru sl zh-Hans zh-Hant） |
| `Notepad5-v26.12.6392-win32-zh-Hans.zip` | 32 位，自带简体中文界面资源 |
| `Notepad5-v26.12.6392-win32-en.zip` | 32 位，纯英文 |
| `Notepad5-v26.12.6392-win32-i18n.zip` | 32 位，11 种界面语言 |

64 位与 32 位的 locale DLL 不通用，请配套使用；`win32` 包可在 32 位与 64 位 Windows 上运行。

解压到固定目录直接运行 `Notepad5.exe` 即可（绿色版，不需要安装）。每个包内附 `SHA256SUMS.txt`。
界面语言可在「设置 → 高级设置 → 界面语言」切换，或在 exe 同目录 `Notepad5.ini` 中写：

```ini
[Settings2]
UILanguage=2052
```

## 界面预览

多标签 + 暗色主题（三个标签各自保持编码、换行格式与滚动位置）：

![多标签与暗色主题](doc/images/multi-tab-dark.png)

关于对话框，右栏是 Gitee 仓库链接：

![关于对话框](doc/images/about-gitee.png)

亮色主题下的同一界面：

![亮色主题](doc/images/light-theme.png)

## 主要特性

- **多标签编辑**：拖入或打开多个文件各占一个标签，每个标签独立保留编码、换行格式、语法方案、撤销历史与滚动位置；
  标签右上角 × 关闭、宽度随标签数量自适应、右键菜单「关闭 / 关闭其他 / 全部关闭」。
- **暗色主题**：窗口、菜单、工具栏、标签栏与编辑区统一暗色，主题内嵌进 exe，单文件开箱即用；
  「设置 → 主题」可选 跟随系统 / 亮色 / 暗色，跟随系统时随 Windows 深浅色实时切换。
- **编码自动识别增强**：无 BOM 的 GB18030 正确识别；与 GBK 字节重合的韩文（UHC/cp949）等经系统字符集检测器判定，不再乱码。
- **免管理员的 Windows 集成**：文件类型关联（24 种常用扩展名）、替换 Windows 记事本，都支持按当前用户（HKCU）生效。
- **语法高亮 / 代码折叠 / 自动完成 / API 列表**：覆盖上游全部语言（见下方清单）。

## 相对上游 r6392 的改动（摘要）

详见文末「本仓库说明」一节。

- 更名 `Notepad4` → `Notepad5`（exe、ini、注册表键、locale DLL、文档）
- 多标签、自绘主题化标签栏、关闭按钮与右键菜单
- 文件类型关联对话框、替换记事本免管理员
- 工具栏图标整套换成 Lucide 线性图标
- 关于对话框显示本仓库链接
- 修复：短行小文件换行丢失（Scintilla 行尾扫描）、「全部关闭」残留空标签、
  切标签后换行被关闭、切回首个标签崩溃、「跟随系统」重启后变暗色
- 编码识别增强（GB18030 / UHC）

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

## 本仓库说明（yuan71058/notepad5）

上游项目：[zufuliu/notepad4](https://github.com/zufuliu/notepad4)（BSD 3-Clause）。
本仓库是个人维护的中文增强分支，在上游 r6392 基础上做了下列修改，并自行用 MinGW-w64 / GCC 构建 64 位版本。
最低支持 Windows 7（与上游一致）。

### 1. 更名 Notepad4 → Notepad5

- 产品名、窗口类名（`Notepad5U`）、`Notepad5.ini`、`Notepad5 DarkTheme.ini`、注册表键
  （`*\shell\Notepad5`、`Applications\Notepad5.exe`）、locale 资源 DLL 名（`Notepad5.dll`）、
  「文件类型关联」的 ProgID（`Notepad5<扩展名>`）全部改为 Notepad5。
- 保留 `res\Notepad4.ico`、`Notepad4.exe.manifest`、`src\Notepad4.{rc,cpp,h,ver}` 等文件名不动，减少对上游补丁的冲突。
- 与旧 Notepad4 可共存，但建议卸载旧的 `%LOCALAPPDATA%\Notepad4`。

### 2. 多标签编辑

- 实现方式：每个标签持有一个 Scintilla 文档（`SCI_CREATEDOCUMENT` / `SCI_SETDOCPOINTER` /
  `SCI_ADDREFDOCUMENT` / `SCI_RELEASEDOCUMENT`），视图始终只显示当前标签的文档；
  应用层为每个标签保存 `EditFileVars`、文件名、编码、EOL、词法分析器、修改与只读标记，切标签时整体换入换出。
- 每个标签独立：编码、换行格式、语法方案、撤销历史、光标与滚动位置、自动换行状态。
- 交互：标签右上角 × 关闭；宽度按窗口宽度 / 标签数量自适应（最小 64 px）；
  右键菜单「关闭 / 关闭其他 / 全部关闭」；「文件 → 关闭标签」（`IDM_FILE_CLOSE`，40042）。
- 关闭窗口与退出时遍历所有标签逐个提示保存（`TabsSaveAll`）。
- 已知限制：命令行一次传入多个文件只打开第一个（与上游行为一致），请用拖放或「文件 → 打开」。

### 3. 标签栏外观

- `SysTabControl32` **不支持** `NM_CUSTOMDRAW`，因此改为自绘：`TCS_OWNERDRAWFIXED` + `WM_DRAWITEM`
  （`TabDrawItem`），并用 `SetWindowSubclass` 处理 `WM_ERASEBKGND` 填主题背景，空隙区域才不会留白。
- 固定宽度模式 `TCS_FIXEDWIDTH` + `TCM_SETITEMSIZE` 由 `TabApplyItemWidth()` 在 `MsgSize` / 标签变动时下发；
  注意 `TCM_SETMINTABWIDTH` 对自绘标签无效，且 `TCM_SETITEMSIZE` 必须在控件已有非零宽度后发送才生效。
- 选中标签提亮（`RGB(56,56,56)`）+ 顶部 2 px 蓝色指示条（`RGB(96,160,240)`），跟随亮色/暗色主题。

### 4. 编码自动识别增强

- 无 BOM 的 **GB18030**（含 4 字节扩展区字符）此前被当作 ANSI 打开，汉字显示为 `\xNN`。
  现在在系统 ANSI 校验失败后，依次尝试 `{54936 GB18030, 950 Big5, 932 Shift-JIS, 949 UHC}` 的有效性回退。
- 与 GBK 字节范围完全重合的文本（例如韩文 UHC/cp949）无法用「有效性」区分，改为调用 Windows MLang
  `IMultiLanguage2::DetectInputCodepage`，仅在**置信度 ≥ 100**、且不是当前 ANSI 代码页、且通过
  `MultiByteToWideChar` 复核时采纳——普通中文文件的置信度只有 86，因此不会被误判。
- 由于 MinGW 的 `libmlang.a` 未导出 `CLSID_CMultiLanguage` / `IID_IMultiLanguage2`，两者在 `src/EditEncoding.cpp` 内定义。
- 已知限制：很短的繁体（Big5）文件仍可能被判为 GBK（字节范围重合，只能靠词频统计，本版未做）。

### 5. Windows 集成（免管理员）

- 新增「设置 → 文件类型关联」对话框（`IDD_FILE_ASSOC`）：24 种常用扩展名
  （txt log ini md json xml c h cpp hpp cs java py go rs js ts php sql bat ps1 sh yaml toml），
  勾选写 `HKCU\Software\Classes`，取消勾选干净移除，不改动系统里已有的「打开方式」偏好。
- 「替换 Windows 记事本」：有管理员权限时写 `HKLM\...\Image File Execution Options\notepad.exe`，
  否则自动退回 `HKCU` 分支（此前非管理员时该选项被直接禁用）。
- 状态检测对 HKLM / HKCU 分别判断，避免旧 HKLM 值把用户自己的 HKCU 设置掩盖掉。

### 6. 暗色主题

- 暗色界面由 `src/DarkMode.cpp` 的 uxtheme 私有 API 实现；编辑区配色来自主题 ini（`[Styles] StyleTheme`）。
- 主题 ini 内嵌进 exe（`RCDATA`，`IDR_DARKTHEME_INI`），`LoadThemeSection` / `LoadThemeString` 在外部文件缺失时
  回退到内嵌资源，因此单文件即可开箱暗色；外部 `Notepad5 DarkTheme.ini` 存在时优先，便于自定义配色。
- 主题下拉三档：跟随系统 / 亮色 / 暗色。**ini 里不写 `StyleTheme` 就表示跟随系统**
  （`SetIntEx` 只在值不等于默认值时才写键，所以读写默认值必须同为 `StyleTheme_AppDefault`）；
  跟随系统时响应 `WM_SETTINGCHANGE`（`IsColorSchemeChangeMessage`）实时切换。
- 工具栏图标：为浅色背景绘制的深灰线稿在暗色下会糊成一片，`MakeDarkModeBitmap()` 对无彩色像素做
  `v → 255 - v` 反相、彩色像素与 alpha 保持不变。

### 7. 工具栏图标

- `res\Toolbar{16,24,32,40,48}.bmp`（27 个图标位，32bpp）整套换成 [Lucide](https://lucide.dev) 线性图标（ISC 许可），
  统一 2 px 描边、纯灰 `0x33` + alpha 抗锯齿，配合上面的反相逻辑在亮/暗两套主题下都清晰。
- 工具栏按钮顺序由 `DefaultToolbarButtons`（可被 ini 的 `ToolbarButtons` 覆盖）决定，不是数组顺序。

### 8. 关于对话框

- 新增本仓库链接（`https://gitee.com/yuan71058/notepad5`，`IDC_GITEE_LINK` / `HELP_LINK_GITEE`），点击用默认浏览器打开。

### 9. 修复的缺陷

| 现象 | 根因 | 处理 |
| --- | --- | --- |
| 小于 64 字节、行很短的文本打开后整段挤成一行（并出现绿色 CR/LF 方块） | `scintilla/src/CellBuffer.cxx` 中 SIMD 之后的逐字节兜底用 `BitTestEx(eolTable, ch)` 判断 CR/LF，在本 MinGW 构建下恒不成立；SIMD 路径要求插入长度 ≥ 64 字节，因此只有短文件触发 | 改为直接比较字节 `ch == '\r' \|\| ch == '\n'`（保留 Unicode 行尾分支）。上游 r6392 同样存在，非本分支引入 |
| 「全部关闭」只关掉一个标签，并残留一个空标签 | 收尾时走 `FileLoad(FileLoadFlag_New)`，而 `TabPrepareForLoad` 只复用「全新空白标签」，否则新开一个 | 新增 `s_bTabReuseForNew` 标志，复位最后一个标签时强制复用当前标签 |
| 切换标签后自动换行被关闭、工具栏换行按钮状态不刷新 | `TabNewEmpty` 把标签的 `EditFileVars` 清零，`fvCurFile.Apply()` 随后把 `fWordWrap=false` 应用到视图 | 建标签后调用 `fv.Init(nullptr, 0)` 继承全局设置；切标签后同步 `fWordWrapG` 并刷新工具栏 |
| 点回第一个标签崩溃（0xc0000005） | 初始文档只有视图持有引用，第一次切走后被释放，标签里留下悬空指针 | 建标签时 `SCI_ADDREFDOCUMENT` 自持一份引用，关闭时再释放 |
| 窗口标题不跟随标签切换 | 切换只重建了状态，没有刷新标题 | `TabSwitchTo` / `TabCloseActive` 后调用 `UpdateWindowTitle()` |
| 「跟随系统」主题重启后变成暗色 | 写用默认值 `StyleTheme_AppDefault`（不写键），读用默认值 `StyleTheme_Dark` | 读取默认值改为 `StyleTheme_AppDefault`，读写一致 |
| 标签栏在暗色下仍是白底 | 自绘代码写在 `NM_CUSTOMDRAW` 分支里，而 Tab 控件根本不会发该通知 | 改为 owner-draw（`TCS_OWNERDRAWFIXED` + `WM_DRAWITEM`）+ 子类化擦背景 |

### 10. 构建方法（MinGW-w64 / GCC）

```bat
set PATH=E:\path\mingw64\bin;E:\path\msys64\usr\bin;%PATH%
cd build\mingw
mingw32-make TRIPLET=x86_64-w64-mingw32 LTO=1 -r -j%NUMBER_OF_PROCESSORS%
```

产物位置：

| 版本 | 输出 |
| --- | --- |
| 多语言（英文界面 + locale DLL） | `build\bin\Release_x64\Notepad5.exe`、`matepath.exe` |
| 简体中文单文件 | `build\bin\Release_x64_zh-Hans\Notepad5.exe`、`matepath.exe` |

其他构建脚本（`build\mingw\`）：

| 脚本 | 作用 |
| --- | --- |
| `build_locale.bat` | 用 `windres` + `g++` 生成 11 种语言的 `locale\<lang>\Notepad5.dll` / `matepath.dll`（上游只有 MSVC 方案） |
| `build_singlelang.ps1 -Lang zh-Hans` | 把 `locale\zh-Hans\*.rc` 编进 exe，产出单文件中文版（编译后自动还原被临时替换的 rc / config.h） |
| `pack_release.ps1` | 打包 en / zh-Hans / i18n 三个发行包（含 `SHA256SUMS.txt`、说明文档）到 `build\release\` |

构建注意事项：

- 先跑过 `build_singlelang.ps1` 再构建多语言版，必须让目标文件重新编译：该脚本把
  `NP2_ENABLE_APP_LOCALIZATION_DLL` 改成 0，若复用残留 `.obj`，链接出来的 exe 里
  `LoadLocalizedResourceDLL()` 已被编译掉，任何 `locale\<lang>\Notepad5.dll` 都不会加载
  （表现为「中文包打开是英文」）。脚本现在会自动删除 `obj\Notepad5\*.obj`、`obj\matepath\*.obj` 与 exe。
- `build\mingw\notepad4.mk` **没有**把 `obj\libscintilla.a` 列为 exe 的依赖，改动 `scintilla\src\*.cxx` 后
  必须先删除 `build\bin\Release_x64\Notepad5.exe`，否则 make 认为无需重链接，改动不会进入可执行文件。
- 本项目同样不跟踪头文件依赖：改 `.h`（如 `Version.h`）后需要删除相关 `.obj` 才会重新编译。
- MSVC 构建可继续使用上游的 `build\VisualStudio\build.bat`（需安装 Visual Studio 2022 与 vswhere）。

### 许可

沿用上游 BSD 3-Clause，详见 [License.txt](License.txt)。上游版权归 zufuliu 及各贡献者所有。
