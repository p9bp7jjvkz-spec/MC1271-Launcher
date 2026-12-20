# MC1271 Launcher 2.3.61

MC1271 启动器源码公开包 / Source distribution. **Minecraft 非官方项目。**

源代码保留在 `MC1271-Launcher-2.3.61-Source.zip` 中，内含 Windows C# / WPF 客户端、Linux/macOS Java 版客户端、构建与测试脚本、中文与英文详细手册、24 种语言的快速入门。此包是开发版源码，不是官网签名安装包。

```sh
git clone https://github.com/p9bp7jjvkz-spec/MC1271-Launcher.git
cd MC1271-Launcher
```

- **Windows (PowerShell 7):** `pwsh -NoProfile -File ./setup.ps1`
- **Linux / macOS:** `sh setup.sh` (requires Bash, curl and unzip)

The setup verifies and extracts the ZIP into `work/`, reuses or downloads Microsoft's .NET 10 SDK into the unpacked project's `.tools/`, and restores NuGet dependencies. It does not replace an existing extracted source tree. Open the extracted folder in VS Code or the Windows `.csproj` in Visual Studio. Read the extracted `README.md` or `README.en.md` first.

不发布签名证书、私钥、账号令牌、生产后台配置或驱动成品；不会自动导入证书或改系统安全设置。Google OAuth 需用自己的桌面客户端配置。MIT 适用于自有代码及说明，第三方许可和商标另见 [发布说明](PUBLICATION-NOTICES.md) 和 ZIP 内的声明。

## Expanded source / 扩展源码

The ZIP now includes the Windows launcher and installer source, portable Java launcher, local account-policy service, Windows admin console, additional historical tests, build and publishing scripts, and WinGet manifests. Windows WPF glass buttons and elastic effects are included. It preserves the Google sign-in implementation. Real credentials, user data, signing material, production deployment and unlicensed assets are not included.

- **Google 登录：** ZIP 里的 `GOOGLE-SIGN-IN.md` 解释如何给公开版配置自己的桌面 OAuth 客户端。
- **账号策略服务（在解压后的源码根目录）：** `dotnet build ./windows/account-policy-server/AccountPolicyServer.csproj -c Release`。
- **Windows 管理台：** `dotnet build ./windows/admin-console/AdminDesk.csproj -c Release`。
- **Windows 启动器：** 继续用仓库根目录的 `pwsh -NoProfile -File ./build.ps1`。之前已经解压过旧包的话，把旧的 `work/MC1271-Launcher-2.3.61-Source` 目录先改名备份再重新运行；脚本不会覆盖你的本地编辑。

Windows 源码包含 WPF 玻璃按钮、弹性动画与对应的历史回归测试。发布脚本只作历史参考，请不要在普通克隆中运行。

## 一键编译 / One-command build

克隆后在仓库根目录运行下面的命令。编译器是 **.NET 10 SDK 自带的 Roslyn C# 编译器**；不需要另装 Visual Studio。脚本先校验并解压 ZIP，再复用或下载 SDK、还原 NuGet 依赖并编译。源码 ZIP 不会被修改。

Run from the repository root after cloning. The scripts use the **Roslyn C# compiler bundled in the .NET 10 SDK**. They verify and unpack the ZIP, find or download the SDK, restore NuGet packages, and build. Visual Studio is optional.

| 目标 / Target | 指令 / Command |
| --- | --- |
| Windows WPF Release (PowerShell 7) | `pwsh -NoProfile -File ./build.ps1` |
| Windows WPF Debug | `pwsh -NoProfile -File ./build.ps1 -Configuration Debug` |
| Windows + portable builds on Windows | `pwsh -NoProfile -File ./build.ps1 -Target All` |
| Linux / macOS Java Edition Release | `sh ./build.sh Release` |
| Linux / macOS Java Edition Debug | `sh ./build.sh Debug` |

输出在解压后相应项目的 `bin/Release` 或 `bin/Debug`。这些命令生成启动器，不生成官网签名 EXE/MSI 或 macOS 签名安装包。Linux/macOS 是可移植 Java 版，不是 Windows WPF 版。已经有 SDK 的 Windows 用户可传 `-Dotnet <dotnet.exe 路径> -NoInstall`。

Outputs go to the relevant project's `bin/Release` or `bin/Debug` directory. These are launcher builds, not the official signed Windows installer or a signed macOS package. Linux/macOS build the portable Java Edition launcher, not the Windows WPF client.

本仓库的 ZIP 对应 2.3.61。如要编译历史版本，请使用对应版本源码和它规定的 SDK。例：2.3.55 的源码包解压后，可用 `dotnet build ./launcher/MC1271.Launcher.csproj -c Release`。不要把 2.3.61 的命令脚本当成所有历史版本的启动入口。

For an older release, use its own source archive and required SDK. For example, from the extracted 2.3.55 source root, run `dotnet build ./launcher/MC1271.Launcher.csproj -c Release`. This repository only contains 2.3.61.

[MIT License](LICENSE) · [Publication notices](PUBLICATION-NOTICES.md)
