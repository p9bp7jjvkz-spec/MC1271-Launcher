# Publication notices / 发布说明

- MIT applies to MC1271 Studio's original code, scripts and documentation. Existing third-party notices remain in the source ZIP; third-party music, logos and other assets with unclear redistribution rights are not covered by MIT.
- This expanded source distribution contains the available Windows launcher and installer sources, portable Java launcher, local account-policy service, Windows admin console, and additional historical tests/build tools. It is not a byte-for-byte archive of the signed Windows installer or live server. The archived policy client lineage was reconstructed from an earlier baseline.
- Google desktop OAuth and Drive client code are included. Real OAuth configuration and tokens are not distributed. See `GOOGLE-SIGN-IN.md` in the ZIP.
- No production credentials, player databases, private keys, certificates, production deployment configuration, compiled installers or drivers are distributed. Public verification keys are not private signing material. Do not expose the local admin console/CLI to the public internet.
- A build does not install drivers or certificates, alter OS security settings, or recreate the official signed installer. The Linux/macOS portable app is Java Edition only.

中文：公开的是现有可分发的功能源码，包含 Google 登录、账号策略服务、管理台、Windows 安装器源码以及可移植 Java 版。不会公开任何真实凭据、证书、私钥、玩家数据、受限素材或生产发布配置。已收录 Windows WPF 玻璃按钮、弹性和可读性代码；这不是官方签名安装包的一比一构建快照。

## Archived publishing tools / 历史发布脚本

Includes the original repository's website, MSI and WinGet publishing helpers and manifests for reference. They target historical artifacts and assume an owner-controlled publisher. Do not run them against production from a clone. Their public URLs and file fingerprints are not credentials. Production publisher configuration remains private.

已保留历史发布脚本和 WinGet 清单供审阅，不含发布服务配置、私钥、真实凭据或证书。不要把历史发布脚本当作一键编译入口。
