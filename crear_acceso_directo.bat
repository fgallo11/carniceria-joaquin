@echo off
rem Crea en el escritorio el acceso directo "Club de Clientes", con el logo como icono.
rem Abre el programa directo con pythonw, sin la ventana negra.
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$c = (Get-Location).Path; $a = (New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop') + '\Club de Clientes.lnk'); $a.TargetPath = $c + '\python\pythonw.exe'; $a.Arguments = 'app.py'; $a.WorkingDirectory = $c; $a.IconLocation = $c + '\static\logo.ico'; $a.Description = 'Club de clientes de Carniceria Joaquin'; $a.Save()"
if errorlevel 1 (
  echo.
  echo No se pudo crear el acceso directo. Se puede crear a mano:
  echo clic derecho en "Abrir Club de Clientes" ^> Enviar a ^> Escritorio.
  pause
  exit /b 1
)
echo Listo: en el escritorio esta el acceso directo "Club de Clientes".
ping -n 5 127.0.0.1 >nul
exit /b 0
