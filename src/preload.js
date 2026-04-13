const { contextBridge, ipcRenderer } = require('electron');

contextBridge.exposeInMainWorld('jarvis', {
  getSavedKey:  ()        => ipcRenderer.invoke('get-saved-key'),
  saveKey:      (key)     => ipcRenderer.invoke('save-key', key),
  clearKey:     ()        => ipcRenderer.invoke('clear-key'),
  sendMessage:  (payload) => ipcRenderer.invoke('send-message', payload),
  minimize:     ()        => ipcRenderer.invoke('win-minimize'),
  maximize:     ()        => ipcRenderer.invoke('win-maximize'),
  hide:         ()        => ipcRenderer.invoke('win-hide'),
  pin:          ()        => ipcRenderer.invoke('win-pin'),
  openUrl:      (url)     => ipcRenderer.invoke('open-url', url),
});
