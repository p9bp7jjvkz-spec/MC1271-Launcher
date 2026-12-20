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

不发布签名证书、私钥、账号令牌、生产后台或驱动；不会自动导入证书或改系统安全设置。Google OAuth 需用自己的桌面客户端配置。MIT 适用于自有代码及说明，第三方许可和商标另见 [发布说明](PUBLICATION-NOTICES.md) 和 ZIP 内的声明。

[MIT License](LICENSE) · [Publication notices](PUBLICATION-NOTICES.md)
