@echo off
setlocal EnableDelayedExpansion
rem ==================================================
rem  HRMS Android - ADB wireless connector
rem  Run from the android folder (or double-click it).
rem ==================================================
set "ADB_PATH=D:\AndroidSDK\platform-tools\adb.exe"
set "PHONE_IP=192.168.0.115:5555"
set "APP_ID=com.emqube.hrms"
set "PROJECT_DIR=%~dp0"

:menu
cls
echo ===================================================
echo             HRMS Android - ADB Wireless Menu
echo ===================================================
echo.
echo  [1] FULL SETUP        (phone plugged in by USB, switches to Wi-Fi)
echo  [2] RECONNECT         (already set up, no USB needed)
echo  [3] CHECK DEVICES     (list connected devices)
echo  [4] BUILD + INSTALL   (build debug APK and install on phone)
echo  [5] RUN APP           (launch HRMS on phone)
echo  [6] DISCONNECT       (drop the wireless connection)
echo  [0] EXIT
echo.
set /p "choice=Choose an option (0-6): "

if "%choice%"=="1" goto full_setup
if "%choice%"=="2" goto reconnect
if "%choice%"=="3" goto check_devices
if "%choice%"=="4" goto build_install
if "%choice%"=="5" goto run_app
if "%choice%"=="6" goto disconnect
if "%choice%"=="0" goto end
echo.
echo Invalid choice.
pause
goto menu

:full_setup
echo.
echo [+] Killing existing ADB server...
"%ADB_PATH%" kill-server
echo [+] Checking for USB connected device...
"%ADB_PATH%" devices
echo [+] Switching device to TCP/IP mode on port 5555...
"%ADB_PATH%" tcpip 5555
echo.
echo [!] UNPLUG THE USB CABLE NOW, THEN PRESS ANY KEY TO CONNECT WIRELESSLY...
pause >nul
goto reconnect

:reconnect
echo.
echo [+] Connecting to %PHONE_IP% wirelessly...
"%ADB_PATH%" connect %PHONE_IP%
echo.
"%ADB_PATH%" devices
goto done

:check_devices
echo.
echo [+] Checking connected devices...
"%ADB_PATH%" devices
goto done

:build_install
echo.
echo [+] Building and installing debug APK on %PHONE_IP%...
pushd "%PROJECT_DIR%"
call gradlew.bat installDebug
set "BUILD_RESULT=!ERRORLEVEL!"
popd
if not "!BUILD_RESULT!"=="0" (
    echo [!] Build or install failed. Check the output above.
) else (
    echo [+] Installed. Use option 5 to launch the app.
)
goto done

:run_app
echo.
echo [+] Launching %APP_ID% on the phone...
"%ADB_PATH%" shell monkey -p %APP_ID% -c android.intent.category.LAUNCHER 1
goto done

:disconnect
echo.
echo [+] Disconnecting %PHONE_IP%...
"%ADB_PATH%" disconnect %PHONE_IP%
goto done

:done
echo.
echo ===================================================
echo Done.
echo ===================================================
pause
goto menu

:end
endlocal
exit /b 0
