@echo off
rem ================================================
rem  Fapiao-Match WPS JS Addon installer (v1.0.0)
rem  Run this bat ON THE TARGET PC, then restart WPS
rem ================================================
setlocal
set "SRC=%~dp0fapiao-match_1.0.0"
set "DEST=%APPDATA%\kingsoft\wps\jsaddons"

if not exist "%SRC%\index.html" (
  echo [ERROR] folder "fapiao-match_1.0.0" not found next to install.bat
  pause
  exit /b 1
)

if not exist "%DEST%" mkdir "%DEST%" >nul 2>nul

echo [1/2] Copying addon files ...
xcopy /E /I /Y "%SRC%" "%DEST%\fapiao-match_1.0.0" >nul
if errorlevel 1 (
  echo [ERROR] copy failed, maybe WPS is running. Close WPS and retry.
  pause
  exit /b 1
)

echo [2/2] Registering plugin in publish.xml ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$d=Join-Path $env:APPDATA 'kingsoft\wps\jsaddons'; $p=Join-Path $d 'publish.xml'; $doc=New-Object System.Xml.XmlDocument; if(Test-Path $p){ $doc.Load($p) } else { $n=$doc.CreateXmlDeclaration('1.0','UTF-8',$null); $doc.AppendChild($n) | Out-Null }; if($null -eq $doc.DocumentElement){ $r=$doc.CreateElement('jsplugins'); $doc.AppendChild($r) | Out-Null }; $found=$false; foreach($n2 in @($doc.DocumentElement.SelectNodes('jsplugin'))){ if($n2.GetAttribute('name') -eq 'fapiao-match'){ $found=$true; $n2.SetAttribute('type','et'); $n2.SetAttribute('url','fapiao-match_1.0.0'); $n2.SetAttribute('version','1.0.0'); $n2.SetAttribute('enable','enable_dev'); $n2.SetAttribute('install','null') } }; if(-not $found){ $e=$doc.CreateElement('jsplugin'); $e.SetAttribute('name','fapiao-match'); $e.SetAttribute('type','et'); $e.SetAttribute('url','fapiao-match_1.0.0'); $e.SetAttribute('version','1.0.0'); $e.SetAttribute('enable','enable_dev'); $e.SetAttribute('install','null'); $e.SetAttribute('customDomain',''); $doc.DocumentElement.AppendChild($e) | Out-Null }; $doc.Save($p); Write-Host 'publish.xml updated'"
if errorlevel 1 (
  echo [ERROR] register failed.
  pause
  exit /b 1
)

echo.
echo Install OK!
echo Next steps:
echo   1. Close ALL WPS windows completely
echo      (also end wps.exe / wpscloudsvr.exe in Task Manager)
echo   2. Reopen WPS, open the data workbook
echo   3. Click ribbon tab [FaPiaoHeXiao] -^> button [FaPiao Yu RuKuDan PiPei]
echo.
pause
