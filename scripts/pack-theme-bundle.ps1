# Generates lib/index.js, lib/invariant.js and lib/client.js for the
# ui-liverpool-theme package directly from src, following the client-bundle
# contract observed in shipped bundles (window.__ModuleLoader__.load with an
# inlined CSS string and plugin exports). Used to produce a dsh.bundle tarball
# on hosts where the full pnpm workspace build is unavailable.
param([string]$Root)

$pkg = Join-Path $Root 'packages/client/ui-liverpool-theme'
$src = Join-Path $pkg 'src'
$lib = Join-Path $pkg 'lib'
New-Item -ItemType Directory -Force -Path $lib | Out-Null

# ---- host face ------------------------------------------------------------
$hostJs = @'
/** Host marker for the Liverpool theme's Client plugin face. */
export const name = 'client-ui-liverpool-theme'
export const inject = []
export function apply(_ctx) {}
'@
[System.IO.File]::WriteAllText((Join-Path $lib 'index.js'), $hostJs, (New-Object System.Text.UTF8Encoding($false)))

# ---- invariant companion --------------------------------------------------
$invJs = @'
/** Package-owned invariant companion for the stateless Liverpool theme plugin. */
const PACKAGE_NAME = '@deepseek-ai/dsh-client-ui-liverpool-theme'
export const name = 'client-ui-liverpool-theme-invariant'
export const inject = ['invariants']
const install = () => {
  // No runtime invariant: this package owns reversible browser presentation only.
}
export const apply = (ctx) => Promise.resolve(ctx.invariants.register(PACKAGE_NAME, install))
'@
[System.IO.File]::WriteAllText((Join-Path $lib 'invariant.js'), $invJs, (New-Object System.Text.UTF8Encoding($false)))

# ---- client bundle --------------------------------------------------------
$themeCss = Get-Content (Join-Path $src 'client/theme.module.css') -Raw
$brandCss = Get-Content (Join-Path $src 'client/brand-icon.module.css') -Raw
$themeJson = [System.Text.Encoding]::UTF8.GetString([System.Text.Encoding]::UTF8.GetBytes($themeCss)) | ConvertTo-Json -Compress
$brandJson = [System.Text.Encoding]::UTF8.GetString([System.Text.Encoding]::UTF8.GetBytes($brandCss)) | ConvertTo-Json -Compress

$clientJs = @"
window.__ModuleLoader__.load({
	id: '@deepseek-ai/dsh-client-ui-liverpool-theme',
	factory: (require) => {
		var module = { exports: {} };
		var exports = module.exports;
		Object.defineProperty(exports, Symbol.toStringTag, { value: 'Module' });
		const themeCss = $themeJson;
		const brandCss = $brandJson;
		function injectCss(css, tagId) {
			if (typeof document === 'undefined') return;
			if (document.querySelector('style[data-plugin-css=' + JSON.stringify(tagId) + ']') !== null) return;
			const tag = document.createElement('style');
			tag.dataset.plugin = '@deepseek-ai/dsh-client-ui-liverpool-theme';
			tag.dataset.pluginCss = tagId;
			tag.textContent = css;
			document.head.appendChild(tag);
		}
		injectCss(themeCss, '@deepseek-ai/dsh-client-ui-liverpool-theme/theme.module.css');
		injectCss(brandCss, '@deepseek-ai/dsh-client-ui-liverpool-theme/brand-icon.module.css');
		const inject = ['theme'];
		function apply(ctx) {
			const root = document.documentElement;
			const previous = root.getAttribute('data-liverpool-theme');
			root.setAttribute('data-liverpool-theme', 'true');
			ctx.effect(() => () => {
				if (previous === null) root.removeAttribute('data-liverpool-theme');
				else root.setAttribute('data-liverpool-theme', previous);
			}, 'ui-liverpool-theme: activation marker');
			const bridge = globalThis.redHarness;
			if (bridge !== undefined && typeof bridge.setThemeSource === 'function') {
				const sourceOf = (snapshot) => {
					const preference = snapshot.preference;
					return preference === 'system' || preference === 'light' || preference === 'dark'
						? preference
						: snapshot.active.colorScheme;
				};
				const sync = (snapshot) => { bridge.setThemeSource(sourceOf(snapshot)).catch(() => undefined); };
				sync(ctx.theme.getTheme());
				ctx.on('theme/change', sync);
			}
		}
		exports.inject = inject;
		exports.apply = apply;
		return module.exports;
	}
});
"@
[System.IO.File]::WriteAllText((Join-Path $lib 'client.js'), $clientJs, (New-Object System.Text.UTF8Encoding($false)))
Write-Host "wrote $lib (index.js, invariant.js, client.js)"
