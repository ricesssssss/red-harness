<p align="center">
  <img src="apps/desktop/assets/brand-icon.png" width="112" height="112" alt="Red Harness icon">
</p>

<h1 align="center">Red Harness</h1>

English | [中文](README.zh.md)

<p align="center"><strong>A Liverpool FC themed desktop client and plugin suite for DeepSeek Harness.</strong></p>

<p align="center">Run the DeepSeek Harness plugin runtime as a focused native app in Liverpool red, manage providers and multimodal models visually, and keep desktop additions isolated as ordinary Harness plugins.</p>

<p align="center">
  <a href="#quick-start">Quick start</a> ·
  <a href="#use-the-plugins-independently">Plugins</a> ·
  <a href="apps/desktop/README.md">Architecture</a> ·
  <a href="LICENSE">MIT License</a>
</p>

<p align="center">
  <img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-171717">
  <img alt="Platforms: macOS, Windows, Linux" src="https://img.shields.io/badge/platform-macOS%20%7C%20Windows%20%7C%20Linux-171717">
  <img alt="Liverpool red" src="https://img.shields.io/badge/colour-Liverpool%20Red-C8102E">
</p>

## Why Red Harness

DeepSeek Harness has a powerful “everything is a plugin” architecture, but its default experience is designed around a CLI-launched Web UI. Red Harness keeps that runtime model, adopts the Pilot Harness desktop shell, and dresses the whole product in the Liverpool FC identity:

- **A real desktop app** — Electron packages the local Harness runtime for macOS, Windows, and Linux, owns native window behavior, and provides a recovery screen when startup needs attention.
- **A Liverpool-themed interface** — the official red `#C8102E` as primary and focus colour, warm whites, and red-tinted “Anfield night” darks across tokens, menus, hover states, settings cards, Markdown, conversation/trajectory navigation, and platform-aware title bars.
- **A Liver-bird product mark** — an original stylised silhouette on the empty conversation, sidebar, About page, recovery screen, and launcher icons.
- **Provider and model management** — connect supported providers, declare an OpenAI-compatible endpoint, manage credentials separately from settings, browse the live model catalog, and identify image-capable models.
- **Workspace context without clutter** — project-aware conversation rows show branch, state, reminder summary, mode, and model details, while Files opens as a true right sidebar.
- **Plugin-first extensions** — the theme, Worktree sidebar, Schedule summary, and Session-log export remain Cordis/DeepSeek Harness rows rather than desktop-only business logic.
- **Reversible customization** — disabling the Liverpool theme row removes its product mark and visual overrides so the stock Harness presentation can take over again.

Red Harness does not replace the DeepSeek Harness agent loop, Session log, tool pipeline, provider contracts, or RPC implementation. Electron owns packaging and native integration; the composed Harness plugin tree remains the application runtime.

## Quick Start

<p align="center"><a href="https://github.com/liverpool-harness/red-harness/releases/latest"><strong>Download Red Harness</strong></a></p>

Download the installer for your system from [GitHub Releases](https://github.com/liverpool-harness/red-harness/releases/latest):

| Platform | Download | Install and handle the security prompt |
|---|---|---|
| **macOS (Apple Silicon)** | [DMG installer](https://github.com/liverpool-harness/red-harness/releases/latest/download/Red-Harness-macOS-arm64.dmg)<br>[ZIP app](https://github.com/liverpool-harness/red-harness/releases/latest/download/Red-Harness-macOS-arm64.zip) | Open the DMG, drag `red-harness.app` into **Applications**, and launch it normally. A formal Release is published only after its Developer ID signature has been verified. Because notarization is not enabled yet, Gatekeeper may still block the first launch; in that case open **System Settings → Privacy & Security**, click **Open Anyway**, then confirm **Open**. Do not run `xattr` or disable Gatekeeper for a formal Release. If macOS reports that the signed app is damaged, delete it, verify the Release checksum, and download it again instead of bypassing the warning. [Apple's security instructions](https://support.apple.com/102445). |
| **Windows (x64)** | [EXE installer](https://github.com/liverpool-harness/red-harness/releases/latest/download/Red-Harness-Windows-x64.exe) | Run the EXE. If Microsoft Defender SmartScreen says **Windows protected your PC**, first confirm that the file came from this Release, then choose **More info → Run anyway**. Do not disable SmartScreen globally. A managed computer may hide this option; contact its administrator instead. [Microsoft's SmartScreen explanation](https://learn.microsoft.com/en-us/windows/apps/package-and-deploy/smartscreen-reputation). |
| **Linux (x64)** | [AppImage](https://github.com/liverpool-harness/red-harness/releases/latest/download/Red-Harness-Linux-x86_64.AppImage)<br>[DEB](https://github.com/liverpool-harness/red-harness/releases/latest/download/Red-Harness-Linux-amd64.deb)<br>[RPM](https://github.com/liverpool-harness/red-harness/releases/latest/download/Red-Harness-Linux-x86_64.rpm) | DEB: <code>sudo apt install ./Red-Harness-Linux-amd64.deb</code><br>RPM: <code>sudo dnf install ./Red-Harness-Linux-x86_64.rpm</code><br>AppImage: <code>chmod +x Red-Harness-Linux-x86_64.AppImage</code>, then <code>./Red-Harness-Linux-x86_64.AppImage</code>. If the file manager blocks execution, enable **Allow executing file as program** in file properties. The preview packages are unsigned, so only accept a package-manager warning after confirming the official Release source. |

The table links to formal end-user Releases, not the seven-day Actions preview artifacts. Formal macOS files must pass Developer ID verification before publication; while they remain unnotarized, the only expected extra step is **Open Anyway** in System Settings. Preview macOS artifacts are ad-hoc signed for CI verification and are not the normal installation path. Once notarization is enabled, the **Open Anyway** step should normally disappear and this guide must be updated with the release pipeline. Windows and Linux preview installers remain unsigned. Only override an operating-system warning for files downloaded from this repository's [official GitHub Release](https://github.com/liverpool-harness/red-harness/releases/latest); do not turn off platform security globally.

After installation, open Red Harness, select a Workspace, then go to **Settings → Providers** to connect a provider and choose one of its available models. No separate DeepSeek Harness installation is required for the desktop app. Source setup and packaging instructions live in [Development](#development), not in the user installation path.

## What is included

| Area | What Red Harness adds | Ownership |
|---|---|---|
| Desktop shell | Native window, local runtime lifecycle, directory dialog, recovery, installers, and platform icons | Electron app |
| Visual system | Liverpool FC inspired design tokens and component contracts | <code>@deepseek-ai/dsh-client-ui-liverpool-theme</code> |
| Workspace Files | Right sidebar, file count, branch summary, row actions, and <code>@path</code> insertion | <code>@deepseek-ai/dsh-ui-worktree</code> |
| Reminder summary | Active reminder count and nearest scheduled time in Session hover details | <code>@deepseek-ai/dsh-ui-schedule-summary</code> |
| Session export | Per-Session ZIP export from the Trajectory toolbar and <code>/export</code> | <code>@deepseek-ai/dsh-session-log-export</code> |
| Providers and models | Configurable adapter, credential/settings UI, live catalog, and multimodal labels | Existing Harness plugins plus the Red Harness desktop profile |

The provider/model experience is deliberately a **profile composition**, not a new provider implementation. It mounts existing adapter, Settings, and Credentials contracts, then replaces the desktop placeholder only after a real provider advertises a usable model.

## Use the plugins independently

The desktop client already includes every plugin below. If you use a local DeepSeek Harness Web profile instead, install only the feature you want with one command; each release asset is a prebuilt <code>dsh.bundle</code>, so no repository clone, YAML patch, or local build is required.

### Liverpool theme

~~~sh
dsh plugin --profile web add https://github.com/liverpool-harness/red-harness/releases/latest/download/deepseek-ai-dsh-client-ui-liverpool-theme-0.1.0-rc.1.tgz
~~~

Applies the Red Harness visual system, the Liverpool palette, and the Liver-bird product mark. Removing the plugin restores the stock Harness presentation. See [theme details](packages/client/ui-liverpool-theme/README.md).

### Files sidebar

~~~sh
dsh plugin --profile web add https://github.com/liverpool-harness/red-harness/releases/latest/download/deepseek-ai-dsh-ui-worktree-0.1.0-rc.5.tgz
~~~

Adds the Workspace-confined right file sidebar, file count, branch summary, row actions, and <code>@path</code> insertion. See [Files plugin details](packages/workspace/ui-worktree/README.md).

### Reminder summary

~~~sh
dsh plugin --profile web add https://github.com/liverpool-harness/red-harness/releases/latest/download/deepseek-ai-dsh-ui-schedule-summary-0.1.0-rc.5.tgz
~~~

Adds active-reminder metadata to Session hover details while the upstream Schedule plugin remains the reminder authority. See [reminder plugin details](packages/schedule/ui-schedule-summary/README.md).

### Session-log export

~~~sh
dsh plugin --profile web add https://github.com/liverpool-harness/red-harness/releases/latest/download/deepseek-ai-dsh-session-log-export-0.1.0-rc.7.tgz
~~~

Adds per-Session ZIP export to the **Trajectory** toolbar and the <code>/export</code> command. See [export plugin details](packages/session-query/session-log-export/README.md).

Restart the Web profile after installation and use <code>dsh --profile web --dump-config</code> to confirm the added row. Files and Reminder summary require the Red Harness UI slot contracts included in Red Harness v0.1.0; older upstream Harness builds can install their bundles but cannot render those two UI contributions.

Remove a plugin with the same package name shown in its details page, for example:

~~~sh
dsh plugin --profile web remove @deepseek-ai/dsh-ui-worktree
~~~

<a id="development"></a>

## Development

~~~sh
git clone https://github.com/liverpool-harness/red-harness.git
cd red-harness
pnpm install
pnpm run desktop:dev
~~~

Run the desktop checks with:

~~~sh
pnpm run desktop:test
pnpm --filter @deepseek-ai/dsh-desktop run typecheck
pnpm --filter @deepseek-ai/dsh-desktop run test:e2e
~~~

Official installers are never built or uploaded from a developer machine. Every verified push to `main`, and a manual workflow dispatch without a release tag, produces seven-day Actions preview artifacts on native macOS, Windows, and Linux runners. A version-matched `v*` tag starts the formal path, verifies the platform artifacts and macOS Developer ID signature, generates `SHA256SUMS.txt`, and publishes the GitHub Release.

On Windows, regenerate the Liver-bird icon set without any Node dependency:

~~~sh
pwsh -File apps/desktop/scripts/generate-liverpool-icons.ps1
~~~

For the underlying system, read the [DeepSeek Harness architecture](docs/architecture.md), [development guide](docs/development.md), and [desktop architecture](apps/desktop/README.md).

## Related projects

Red Harness follows the community-standard DSH fan-theme workflow and desktop-packaging routes that these projects established:

- [Pilot Harness](https://github.com/op7418/pilot-harness) — the Electron desktop shell and plugin suite this project forks and rethemes.
- [dsh-endfield-ui](https://github.com/rison114514/dsh-endfield-ui) — an industrial fan theme shipped as a standard `dsh.bundle` plugin plus an optional Electron shell; the canonical two-stage workflow (standard plugin first, desktop shell consuming the bundle second).
- [Catppuccin-dsh-theme](https://github.com/zhijun-dai/Catppuccin-dsh-theme) — a pure theme plugin whose component-level accents (message bubbles, tool-call rows, code tags, gradient headline) and zero-intrusion teardown inspire the Liverpool accent layer.
- [dsh-oh-my-theme](https://github.com/zhxqc/dsh-oh-my-theme) — a hand-written, build-free theme + file-workbench plugin with multiple skins.
- [deepseek-harness-desktop](https://github.com/ucas-liumk/deepseek-harness-desktop) — the Tauri + WebView desktop-packaging route with per-launch API credentials and a native release matrix.

The Liverpool palette (official red `#C8102E`, white, gold, green, "Anfield night" darks) is documented once in [docs/liverpool-palette.md](docs/liverpool-palette.md).

## Upstream, attribution, and trademark notice

Red Harness is an independent community project derived from the MIT-licensed [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness) and from the MIT-licensed [Pilot Harness](https://github.com/op7418/pilot-harness) desktop shell and plugin suite, whose visual language was itself inspired by [CodePilot](https://github.com/op7418/CodePilot). It is not an official product of DeepSeek, of the Liverpool Football Club, or of any football organisation, and it is not endorsed by or affiliated with any of them. “DeepSeek”, “DeepSeek Harness”, “CodePilot”, “Liverpool”, “Liverpool FC”, and the Liverpool FC crest remain the property of their respective owners. The in-app Liver-bird mark is an original stylised silhouette inspired by Liverpool's public symbol, not the official club crest.

## License

Red Harness is available under the [MIT License](LICENSE). Third-party software and licenses are listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
