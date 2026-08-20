import { contextBridge, ipcRenderer } from 'electron'

contextBridge.exposeInMainWorld('redHarness', {
  platform: process.platform,
  versions: {
    electron: process.versions.electron,
    chrome: process.versions.chrome,
  },
  restart: () => ipcRenderer.invoke('red-harness:restart') as Promise<boolean>,
  pickDirectory: () => ipcRenderer.invoke('red-harness:pick-directory') as Promise<string | null>,
  showDataFolder: () => ipcRenderer.invoke('red-harness:show-data-folder') as Promise<boolean>,
  copyDiagnostics: () => ipcRenderer.invoke('red-harness:copy-diagnostics') as Promise<boolean>,
  setThemeSource: (source: 'system' | 'light' | 'dark') => (
    ipcRenderer.invoke('red-harness:set-theme-source', source) as Promise<boolean>
  ),
})

window.addEventListener('DOMContentLoaded', () => {
  document.documentElement.dataset.pilotDesktop = 'true'
  document.documentElement.dataset.pilotPlatform = process.platform
})
