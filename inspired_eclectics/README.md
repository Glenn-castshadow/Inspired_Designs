# Inspired Eclectics Design Study

This is a static concept site. Use the PowerShell helpers in this folder to run it locally.

## Start the local server

```powershell
powershell -ExecutionPolicy Bypass -File .\start-local-server.ps1
```

The site will be available at `http://127.0.0.1:4173/`.

If you want a different port:

```powershell
powershell -ExecutionPolicy Bypass -File .\start-local-server.ps1 -Port 4174
```

If you want to share it on your local network:

```powershell
powershell -ExecutionPolicy Bypass -File .\start-local-server.ps1 -BindHost 0.0.0.0
```

## Stop the local server

```powershell
powershell -ExecutionPolicy Bypass -File .\stop-local-server.ps1
```

## Files

- `index.html` is the homepage
- `styles.css` contains the visual system and responsive layout
- `script.js` powers the design-study theme switcher
- `assets/images` contains the local copies of the reused site assets
