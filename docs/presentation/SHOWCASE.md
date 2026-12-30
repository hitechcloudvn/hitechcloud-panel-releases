<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Panel releases"></p>

# HiTechCloud Panel releases: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Signed downloads and the install script of HiTechCloud Panel, no source code.

Download: [PowerPoint](hitechcloud-panel-releases-en.pptx) · [PDF](hitechcloud-panel-releases-en.pdf)

## Why one download place

| Before | With this project |
| --- | --- |
| Packages are copied from several websites | This repository is the only download source |
| You cannot tell if a file was changed | Checksums are signed with the release key |
| "Latest" may be a different component | The newest panel and CLI versions have their own address |

## What is published

<img src="images/features-en.png" alt="Packages; install.sh; Signatures; Version files">

## Screenshots

**User panel (demo data)**

<img src="../../docs/presentation/images/shot-user-dashboard.png" alt="User panel (demo data)">

**HiTechAdmin, WebEngine configuration (demo data)**

<img src="../../docs/presentation/images/shot-admin-webservers.png" alt="HiTechAdmin, WebEngine configuration (demo data)">

**HiTechAdmin, hosting plans (demo data)**

<img src="../../docs/presentation/images/shot-admin-plans.png" alt="HiTechAdmin, hosting plans (demo data)">

## What the install script does

<img src="images/flow-en.png" alt="Find the version → Download → Verify → Install">

## What you find here

| Part | What it does |
| --- | --- |
| Releases page | Packages, named component-v and version, for example panel-v4.3.2 |
| install.sh | The script behind get.panel.hitechcloud.vn |
| SHA256SUMS | Checksums of all files in a release |
| SHA256SUMS.asc, SHA256SUMS.sig | GPG and Ed25519 signatures of that file |

## Install

1. Take a fresh, supported Linux server and sign in as root
2. Run the install command
3. Read the addresses and the sign-in it prints at the end

```bash
# install on a fresh, supported server, as root
bash <(curl -fsSL https://get.panel.hitechcloud.vn)

# newest versions, as plain text
curl https://get.panel.hitechcloud.vn/version
curl https://get.panel.hitechcloud.vn/cli-version

# check files you downloaded yourself
gpg --verify SHA256SUMS.asc SHA256SUMS
sha256sum -c --ignore-missing SHA256SUMS
```

## Good to know

- **Older releases.** Releases from before signing was introduced have SHA256SUMS only
- **Failed check.** A file that does not verify is not run. Download it again and report it if it repeats
- **Binary licence.** You may use the packages under the HiTechCloud Panel Binary License

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-panel-releases-en.pdf)
