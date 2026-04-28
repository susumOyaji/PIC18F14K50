@echo off
chcp 65001 >nul
echo ===================================================
echo   PIC18F14K50 ^& Pico ファームウェア自動ビルドツール
echo ===================================================
echo.

echo [1/2] PIC18F14K50 ターゲットファームウェアのビルド中 (XC8)...
"C:\Program Files\Microchip\xc8\v3.10\bin\xc8-cc.exe" -mcpu=18F14K50 -mdfp="C:/Program Files/Microchip/MPLABX/v6.30/packs/Microchip/PIC18F-K_DFP/1.15.303/xc8" target_firmware/main.c -o target_firmware/main.hex
if %ERRORLEVEL% equ 0 (
    echo -^> 成功: target_firmware\main.hex が生成されました。
) else (
    echo -^> エラー: PIC18Fのビルドに失敗しました。
)
echo.

echo [2/2] Raspberry Pi Pico プログラマーのビルド中 (Ninja/CMake)...
"%USERPROFILE%\.pico-sdk\ninja\v1.12.1\ninja.exe" -C build
if %ERRORLEVEL% equ 0 (
    echo -^> 成功: build\PIC18F14K50.uf2 が生成されました。
) else (
    echo -^> エラー: Picoプロジェクトのビルドに失敗しました。
)
echo.

echo ===================================================
echo すべてのビルドプロセスが完了しました。
echo ===================================================
pause
