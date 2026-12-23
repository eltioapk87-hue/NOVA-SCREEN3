
const { app, BrowserWindow } = require("electron");

function createWindow() {
  const win = new BrowserWindow({
    width: 900,
    height: 600,
    minWidth: 700,
    minHeight: 450,
    title: "NOVA SCREEN",
    autoHideMenuBar: true,
    backgroundColor: "#101010",
    icon: "NOVA_SCREEN.ico",
    webPreferences: {
      contextIsolation: true,
      nodeIntegration: false
    }
  });

  win.loadURL("https://tubular-sunburst-f0a988.netlify.app/");
}

app.whenReady().then(createWindow);

app.on("window-all-closed", () => {
  app.quit();
});
