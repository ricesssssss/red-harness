# `@deepseek-ai/dsh-client-ui-liverpool-theme`

English | [中文](README.zh.md)

An ordinary DeepSeek Harness Client plugin that applies the Liverpool FC / Red Harness visual language without replacing Harness state or interaction logic.

The plugin owns its stylesheet and an activation marker. Unloading or disabling the plugin removes both, allowing the stock Harness theme to take over again. Its light and dark palettes define the same Pilot colors/platform surfaces and Harness semantic alias, component, and shadow token sets, so a later plugin stylesheet cannot leave light text, sidebar material, Markdown, control, scrollbar, or elevation values active under the dark palette. Desktop-only title-bar adjustments remain gated by the desktop preload attributes; the design tokens and component styling also work in a browser Harness client.

The brand palette is the Liverpool club identity: the official red `#C8102E` as the primary and focus color, warm whites with a hint of red for light surfaces, and red-tinted "Anfield night" darks. The CodePilot reference sheet contributed the geometry (radius tiers, sidebar width, density), so the Red Harness look keeps the same layout discipline as Pilot Harness while replacing its neutral monochrome palette.

In the desktop shell, the plugin also forwards the selected `system`/`light`/`dark` preference through the optional preload bridge. Electron's native material, non-transparent window backing, and Windows caption controls therefore follow the application preference. The main process accepts only Electron's three native theme source values; a regular browser has no bridge and keeps the same CSS behavior without desktop coupling.

The plugin also owns the Red Harness Liver-bird product mark used by the empty conversation, expanded and collapsed sidebar, and About page. Its generated data URL travels inside the client bundle, so the brand does not depend on an Electron asset URL and disappears with the rest of the theme when the plugin unloads. Native launcher icons are generated separately with platform optical padding; in-app marks use the edge-to-edge derivative so they retain their intended component size. In the collapsed rail, the brand toggle occupies the same centered 36px control slot as Chat, Add Workspace, and Search.

## Installation

Install the prebuilt bundle into a local DeepSeek Harness Web profile:

```sh
dsh plugin --profile web add https://github.com/liverpool-harness/red-harness/releases/latest/download/deepseek-ai-dsh-client-ui-liverpool-theme-0.1.0-rc.1.tgz
```

Restart the Web profile, then confirm `liverpool-theme` with `dsh --profile web --dump-config`. Remove the package with `dsh plugin --profile web remove @deepseek-ai/dsh-client-ui-liverpool-theme` to restore the stock presentation.

### Building the bundle offline

The release pipeline packs this package with `pnpm --filter @deepseek-ai/dsh-client-ui-liverpool-theme pack`. On hosts where a full `pnpm install` of the workspace is not available, `scripts/pack-theme-bundle.ps1` emits `lib/index.js`, `lib/invariant.js`, and the loader-compatible `lib/client.js` directly from `src/` (no build tooling beyond PowerShell), then `npm pack` produces the same `deepseek-ai-dsh-client-ui-liverpool-theme-<version>.tgz`. This fallback was verified end-to-end: `dsh plugin --profile web add <tgz>` followed by `dsh --profile web --dump-config` mounts `id: liverpool-theme`.

## Model Experience

None, as this browser-side visual theme registers no model-facing context, tool, event, or request content.

#### KV Cache effect

None; loading or unloading the theme changes only client presentation.

## Known Limitations and Deferred Work

- The generated brand stylesheet must be refreshed with `pwsh -File apps/desktop/scripts/generate-liverpool-icons.ps1` whenever the Liver-bird artwork in that script changes. On machines with `pnpm` installed, `pnpm --filter @deepseek-ai/dsh-desktop run icons` regenerates the CodePilot-era assets instead; keep the two pipelines' outputs in sync.
- Brand seats use explicit `data-pilot-brand-mark` presentation hooks inherited from the Pilot Harness shell. New upstream brand locations require a hook and a visual audit before the theme can replace them reversibly.
- The Liver-bird mark is an original stylized silhouette, not the official Liverpool FC crest; it intentionally avoids club trademarks while staying recognizable as a liver bird on a branch.
