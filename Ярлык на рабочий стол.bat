@echo off
chcp 65001 >nul
cd /d "%~dp0"
powershell -NoProfile -Command "$d=(Get-Location).Path;$h=Get-ChildItem -LiteralPath $d -Filter *.html|Select-Object -First 1;if(-not $h){exit 2};$k=$env:ZDESK;if(-not $k){$k=[Environment]::GetFolderPath('Desktop')};try{$l=(New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path $k ($h.BaseName+'.lnk')));$l.TargetPath=$h.FullName;$l.WorkingDirectory=$d;$l.IconLocation=(Join-Path $d 'icon.ico')+',0';$l.Save()}catch{exit 3}"
if errorlevel 3 echo Не вышло. Положи папку с игрой туда, где в пути только английские буквы, и запусти ещё раз.& goto end
if errorlevel 2 echo Сначала распакуй архив, потом запусти этот файл из папки с игрой.& goto end
echo Готово: ярлык лежит на рабочем столе. Папку с игрой теперь не двигай.
:end
if not defined ZDESK pause
