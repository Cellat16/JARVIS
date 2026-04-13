const { app, BrowserWindow, ipcMain, globalShortcut, Tray, Menu, nativeImage, shell } = require('electron');
const path = require('path');
const https = require('https');
const Store = require('./store');

let win, tray;
const store = new Store();

function createWindow() {
  win = new BrowserWindow({
    width: 1100,
    height: 700,
    minWidth: 900,
    minHeight: 600,
    frame: false,
    transparent: false,
    backgroundColor: '#010810',
    webPreferences: {
      nodeIntegration: false,
      contextIsolation: true,
      preload: path.join(__dirname, 'preload.js')
    },
    show: false,
    icon: path.join(__dirname, '..', 'assets', 'icon.ico')
  });

  win.loadFile(path.join(__dirname, 'renderer', 'index.html'));
  win.once('ready-to-show', () => win.show());
  win.on('closed', () => { win = null; });
}

function createTray() {
  const iconPath = path.join(__dirname, '..', 'assets', 'tray.ico');
  let icon;
  try { icon = nativeImage.createFromPath(iconPath); } 
  catch(e) { icon = nativeImage.createEmpty(); }
  
  tray = new Tray(icon);
  tray.setToolTip('J.A.R.V.I.S.');
  tray.setContextMenu(Menu.buildFromTemplate([
    { label: 'JARVIS Aç', click: () => win && win.show() },
    { label: 'Gizle', click: () => win && win.hide() },
    { type: 'separator' },
    { label: 'Çıkış', click: () => app.quit() }
  ]));
  tray.on('click', () => win && (win.isVisible() ? win.hide() : win.show()));
}

app.whenReady().then(() => {
  createWindow();
  createTray();
  globalShortcut.register('CommandOrControl+Shift+J', () => {
    if (win) win.isVisible() ? win.hide() : (win.show(), win.focus());
  });
});

app.on('window-all-closed', () => { if (process.platform !== 'darwin') app.quit(); });
app.on('will-quit', () => globalShortcut.unregisterAll());

// ── IPC Handlers ──────────────────────────────────────

ipcMain.handle('get-saved-key', () => store.get('apiKey') || '');
ipcMain.handle('save-key', (e, key) => { store.set('apiKey', key); return true; });
ipcMain.handle('clear-key', () => { store.delete('apiKey'); return true; });

ipcMain.handle('send-message', async (e, { apiKey, messages, system }) => {
  return new Promise((resolve) => {
    const body = JSON.stringify({
      model: 'claude-sonnet-4-20250514',
      max_tokens: 1000,
      system,
      messages
    });

    const req = https.request({
      hostname: 'api.anthropic.com',
      path: '/v1/messages',
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': apiKey,
        'anthropic-version': '2023-06-01',
        'Content-Length': Buffer.byteLength(body)
      }
    }, (res) => {
      let data = '';
      res.on('data', chunk => data += chunk);
      res.on('end', () => {
        try {
          const parsed = JSON.parse(data);
          if (parsed.error) resolve({ error: parsed.error.message });
          else resolve({ text: parsed.content?.map(c => c.text || '').join('') || '' });
        } catch(err) {
          resolve({ error: 'Yanıt ayrıştırılamadı.' });
        }
      });
    });

    req.on('error', err => resolve({ error: err.message }));
    req.write(body);
    req.end();
  });
});

ipcMain.handle('win-minimize', () => win && win.minimize());
ipcMain.handle('win-maximize', () => win && (win.isMaximized() ? win.unmaximize() : win.maximize()));
ipcMain.handle('win-hide', () => win && win.hide());
ipcMain.handle('win-pin', () => {
  if (!win) return false;
  const v = !win.isAlwaysOnTop();
  win.setAlwaysOnTop(v);
  return v;
});
ipcMain.handle('open-url', (e, url) => shell.openExternal(url));
