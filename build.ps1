# Juniperium - Windows Build System

$APP_NAME = "Juniperium"
$VERSION_NUM = "0.1.0"
$RELEASE = "-r0"
$VERSION = "$VERSION_NUM$RELEASE"

$PYTHON = "python"
$MAIN = "src/main.py"

function Show-Help {
    Write-Host "$APP_NAME $VERSION"
    Write-Host "Available commands:"
    Write-Host "  (default)          - Build Juniperium"
    Write-Host "  run                - Run Juniperium"
    Write-Host "  install-deps       - Install dependencies"
    Write-Host "  install-pyinstaller - Install PyInstaller"
    Write-Host "  check              - Check Python syntax"
    Write-Host "  build              - Build executable"
    Write-Host "  build-clean        - Clean PyInstaller build"
    Write-Host "  clean              - Remove generated files"
    Write-Host "  version            - Display version"
    Write-Host "  help               - Show this help"
}

switch ($args[0]) {
    "run" {
        & $PYTHON $MAIN
    }

    "install-deps" {
        & $PYTHON -m pip install -r requirements.txt
    }

    "install-pyinstaller" {
        & $PYTHON -m pip install pyinstaller
    }

    "check" {
        & $PYTHON -m py_compile $MAIN
    }

    "build" {
        & $PYTHON -m PyInstaller `
            --name $APP_NAME `
            --onefile `
            --clean `
            $MAIN
    }

    "build-clean" {
        & $PYTHON -m PyInstaller `
            --name $APP_NAME `
            --onefile `
            --clean `
            $MAIN
    }

    "clean" {
        Remove-Item -Recurse -Force build, dist -ErrorAction SilentlyContinue
        Remove-Item -Force "$APP_NAME.spec" -ErrorAction SilentlyContinue

        Get-ChildItem -Path . -Filter "__pycache__" -Recurse -Directory |
            Remove-Item -Recurse -Force -ErrorAction SilentlyContinue

        Get-ChildItem -Path . -Filter "*.pyc" -Recurse -File |
            Remove-Item -Force -ErrorAction SilentlyContinue
    }

    "version" {
        Write-Host "$APP_NAME $VERSION"
    }

    "help" {
        Show-Help
    }

    default {
        & $PYTHON -m PyInstaller `
            --name $APP_NAME `
            --onefile `
            --clean `
            $MAIN
    }
}