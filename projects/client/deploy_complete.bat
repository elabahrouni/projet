@echo off
title Complete Qt Application Deployment
echo.
echo ========================================
echo   COMPLETE QT APPLICATION DEPLOYMENT
echo ========================================
echo.

set QTDIR=C:\Qt\6.7.3\mingw_64
set QTTOOLS=C:\Qt\Tools\mingw1120_64
set BUILDDIR=build\release
set APPNAME=LogisticsApp.exe

echo Setting up environment...
set PATH=%QTDIR%\bin;%QTTOOLS%\bin;%PATH%

echo.
echo Step 1: Building application...
cd build
qmake ..\LogisticsApp.pro
mingw32-make clean
mingw32-make
if errorlevel 1 (
    echo ERROR: Build failed!
    pause
    exit /b 1
)

echo.
echo Step 2: Creating deployment directory...
cd release
if not exist platforms mkdir platforms
if not exist sqldrivers mkdir sqldrivers
if not exist styles mkdir styles

echo.
echo Step 3: Copying Qt Core DLLs...
copy "%QTDIR%\bin\Qt6Core.dll" .
copy "%QTDIR%\bin\Qt6Gui.dll" .
copy "%QTDIR%\bin\Qt6Widgets.dll" .
copy "%QTDIR%\bin\Qt6Sql.dll" .
copy "%QTDIR%\bin\Qt6Charts.dll" .
copy "%QTDIR%\bin\Qt6OpenGL.dll" .
copy "%QTDIR%\bin\Qt6OpenGLWidgets.dll" .
copy "%QTDIR%\bin\Qt6PrintSupport.dll" .

echo.
echo Step 4: Copying MinGW Runtime DLLs...
copy "%QTTOOLS%\bin\libgcc_s_seh-1.dll" .
copy "%QTTOOLS%\bin\libstdc++-6.dll" .
copy "%QTTOOLS%\bin\libwinpthread-1.dll" .

echo.
echo Step 5: Copying Qt Platform Plugins...
copy "%QTDIR%\plugins\platforms\qwindows.dll" platforms\
copy "%QTDIR%\plugins\platforms\qminimal.dll" platforms\

echo.
echo Step 6: Copying SQL Drivers...
copy "%QTDIR%\plugins\sqldrivers\qsqlite.dll" sqldrivers\

echo.
echo Step 7: Copying Styles...
copy "%QTDIR%\plugins\styles\qwindowsvistastyle.dll" styles\

echo.
echo Step 8: Testing application...
echo Testing if %APPNAME% can start...
start /wait %APPNAME%

echo.
echo ========================================
echo   DEPLOYMENT COMPLETED SUCCESSFULLY!
echo ========================================
echo.
echo Application location: %CD%\%APPNAME%
echo.
echo Required files copied:
echo - Qt6 Core DLLs (Core, Gui, Widgets, Sql, Charts, OpenGL)
echo - MinGW Runtime DLLs
echo - Platform plugins (Windows)
echo - SQL drivers (SQLite)
echo - Style plugins
echo.
echo The application should now run without DLL errors!
echo.
pause
