<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Panel releases: Signed downloads and the install script of HiTechCloud Panel, no source code"></p>

# HiTechCloud Panel releases

**English** · [Tiếng Việt](README.vi.md)

Every installation and update of HiTechCloud Panel downloads from this repository. It publishes the built packages of the panel, HiTechAdmin, hitechcloudcli and the add-ons, each with checksums and a signature. The install script checks both before it runs anything. The source code is not published here.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-panel-releases-en.pptx), [PDF](docs/presentation/hitechcloud-panel-releases-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="What is published: Packages; install.sh; Signatures; Version files"></p>

<p align="center">
<img src="docs/presentation/images/shot-user-dashboard.png" width="32%" alt="User panel (demo data)">
<img src="docs/presentation/images/shot-admin-webservers.png" width="32%" alt="HiTechAdmin, WebEngine configuration (demo data)">
<img src="docs/presentation/images/shot-admin-plans.png" width="32%" alt="HiTechAdmin, hosting plans (demo data)">
</p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Find the version → Download → Verify → Install"></p>

## Install

On a fresh supported Linux server, as root:

```sh
bash <(curl -fsSL https://get.panel.hitechcloud.vn)
```

[`install.sh`](install.sh) downloads `hitechcloudcli` for the machine's architecture from the newest `cli-v*` release, or from the version set with `HITECHCLOUD_VERSION` or `--version`. It checks the GPG signature `SHA256SUMS.asc`, or without gpg the Ed25519 signature `SHA256SUMS.sig`, then the binary against `SHA256SUMS`. Only then does it run `hitechcloudcli server-install` with the same options. Full guide: <https://panel.hitechcloud.vn/docs/articles/install-update/install/>

## How releases are named

Each component has its own release, `<component>-v<version>`, for example `panel-v4.3.2`, `cli-v4.3.2` or `admin-v4.0.6`. See the [Releases](https://github.com/hitechcloudvn/hitechcloud-panel-releases/releases) page.

GitHub's "Latest" label can point to any component. The newest versions of the panel and the CLI are published as text files:

| Component | Address |
| --- | --- |
| Panel | <https://get.panel.hitechcloud.vn/version> |
| hitechcloudcli | <https://get.panel.hitechcloud.vn/cli-version> |

They name the newest `panel-v*` and `cli-v*` release that is not a pre-release.

## Verify downloads

The key is **HiTechCloud Release Signing**:

```text
Fingerprint: 9A8B 5A33 8EF9 F1E5 8AD2  5368 B005 666B C054 D302
```

```sh
gpg --recv-keys 9A8B5A338EF9F1E58AD25368B005666BC054D302   # or import the key published at panel.hitechcloud.vn
gpg --verify SHA256SUMS.asc SHA256SUMS                     # must be a good signature from the fingerprint above
sha256sum -c --ignore-missing SHA256SUMS                   # every downloaded file must report OK
```

Releases published before signing was introduced have `SHA256SUMS` only.

## Links

- Website and documentation: <https://panel.hitechcloud.vn>
- Licences for commercial and Enterprise use: <https://licensing.hitechcloud.vn>
- Support: <https://support.hitechcloud.vn>
- Demo: <https://demo.panel.hitechcloud.vn>

## Licence

The packages are under the [HiTechCloud Panel Binary License](LICENSE). Third-party components inside the packages keep their own licences.

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md)
