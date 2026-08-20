/** Client-owned Liverpool theme activation and reversible teardown marker. */
import type { ClientContext } from '@deepseek-ai/dsh-client-runtime/client'
import type { ThemeSnapshot } from '@deepseek-ai/dsh-client-ui-theme/client'
import './brand-icon.module.css'
import './theme.module.css'

export const inject = ['theme']

interface RedHarnessDesktopBridge {
  setThemeSource?: (source: 'system' | 'light' | 'dark') => Promise<boolean>
}

function nativeThemeSource(snapshot: ThemeSnapshot): 'system' | 'light' | 'dark' {
  if (snapshot.preference === 'system' || snapshot.preference === 'light' || snapshot.preference === 'dark') {
    return snapshot.preference
  }
  return snapshot.active.colorScheme
}

function syncNativeTheme(snapshot: ThemeSnapshot): void {
  const bridge = (globalThis as { redHarness?: RedHarnessDesktopBridge }).redHarness
  if (bridge?.setThemeSource === undefined) return
  void bridge.setThemeSource(nativeThemeSource(snapshot)).catch(() => undefined)
}

export function apply(ctx: ClientContext): void {
  const root = document.documentElement
  const previous = root.getAttribute('data-liverpool-theme')
  root.setAttribute('data-liverpool-theme', 'true')
  ctx.effect(() => () => {
    if (previous === null) root.removeAttribute('data-liverpool-theme')
    else root.setAttribute('data-liverpool-theme', previous)
  }, 'ui-liverpool-theme: activation marker')
  ctx.effect(() => {
    syncNativeTheme(ctx.theme.getTheme())
    return ctx.on('theme/change', syncNativeTheme)
  }, 'ui-liverpool-theme: desktop native palette sync')
}
