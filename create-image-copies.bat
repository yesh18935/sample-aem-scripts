@echo off
setlocal EnableExtensions

rem The input folder is the first argument. Pass it in quotes, e.g.:
rem   create-image-copies.bat "D:\path\to\your\images"
rem You can also drag a folder onto this .bat file in Explorer.
rem
rem Usage: create-image-copies.bat [folder]
rem Creates 25 copies of every image file in the folder and all of its subfolders.
rem Copies sit beside the original: photo.jpg -> photo_copy001.jpg ... photo_copy025.jpg
rem If no folder is given, the folder this script is in is used.

set "TARGET=%~1"
if "%TARGET%"=="" set "TARGET=%~dp0"

if not exist "%TARGET%" (
  echo Folder not found: "%TARGET%"
  exit /b 1
)

echo This will create 25 copies of every image file under:
echo   %TARGET%
set /p "ANSWER=Continue? (Y/N): "
if /i not "%ANSWER%"=="Y" (
  echo Cancelled.
  exit /b 0
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "$exts = '.jpg','.jpeg','.png','.gif','.bmp','.webp','.tif','.tiff'; $src = @(Get-ChildItem -LiteralPath $env:TARGET -Recurse -File | Where-Object { $exts -contains $_.Extension.ToLower() -and $_.BaseName -notmatch '_copy\d{3}$' }); $n = 0; foreach ($f in $src) { for ($i = 1; $i -le 25; $i++) { $dest = Join-Path $f.DirectoryName ('{0}_copy{1:D3}{2}' -f $f.BaseName, $i, $f.Extension); if (-not (Test-Path -LiteralPath $dest)) { Copy-Item -LiteralPath $f.FullName -Destination $dest; $n++ } } }; Write-Host ('Done. {0} source images, {1} copies created.' -f $src.Count, $n)"

endlocal
