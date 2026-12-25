$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

Write-Host "[1/3] Checking Python syntax..."
python -m py_compile "$Root\Android_APK_Builder.py"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "[2/3] Building standalone executable with PyInstaller..."
$PyInstallerArgs = @(
    '--noconfirm',
    '--clean',
    '--onefile',
    '--windowed',
    '--name', 'Android_APK_Builder',
    '--icon', "$Root\assets\app.ico",
    '--version-file', "$Root\build\version_info.txt",
    '--add-data', "$Root\assets\app.ico;assets",
    '--add-data', "$Root\assets\app.png;assets",
    '--collect-data', 'certifi',
    '--hidden-import', 'certifi',
    '--distpath', "$Root\dist",
    '--workpath', "$Root\build\pyinstaller_work",
    '--specpath', "$Root\build",
    '--exclude-module', 'torch',
    '--exclude-module', 'torchvision',
    '--exclude-module', 'matplotlib',
    '--exclude-module', 'numpy',
    '--exclude-module', 'scipy',
    '--exclude-module', 'pandas',
    '--exclude-module', 'cv2',
    '--exclude-module', 'PyQt5',
    '--exclude-module', 'PyQt6',
    '--exclude-module', 'PySide6',
    '--exclude-module', 'PIL',
    '--exclude-module', 'IPython',
    '--exclude-module', 'gradio',
    '--exclude-module', 'transformers',
    '--exclude-module', 'onnxruntime',
    "$Root\Android_APK_Builder.py"
)
pyinstaller @PyInstallerArgs
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

$Iscc = 'C:\Program Files\Inno Setup 7\ISCC.exe'
if (-not (Test-Path $Iscc)) {
    $Iscc = 'C:\Program Files (x86)\Inno Setup 6\ISCC.exe'
}
if (-not (Test-Path $Iscc)) {
    throw "Inno Setup Compiler (ISCC.exe) not found."
}

Write-Host "[3/3] Building Windows Installer with Inno Setup..."
& $Iscc "$Root\installer\Android_APK_Builder.iss"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "Build complete!"
Get-ChildItem "$Root\dist" | Format-Table Name, Length, LastWriteTime
