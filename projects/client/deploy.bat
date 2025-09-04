@echo off
echo ========================================
echo   Logistics Management System Deployment
echo ========================================

set QTDIR=C:\Qt\6.7.3\mingw_64
set PATH=%QTDIR%\bin;C:\Qt\Tools\mingw1120_64\bin;%PATH%

echo.
echo Building application...
cd build
qmake ..\LogisticsApp.pro
mingw32-make clean
mingw32-make

if not exist "release\LogisticsApp.exe" (
    echo ERROR: Build failed!
    pause
    exit /b 1
)

echo.
echo Copying Qt libraries...
copy "%QTDIR%\bin\Qt6Core.dll" "release\"
copy "%QTDIR%\bin\Qt6Gui.dll" "release\"
copy "%QTDIR%\bin\Qt6Widgets.dll" "release\"
copy "%QTDIR%\bin\Qt6Sql.dll" "release\"
copy "%QTDIR%\bin\Qt6Charts.dll" "release\"

echo.
echo Copying Qt plugins...
if not exist "release\platforms" mkdir "release\platforms"
copy "%QTDIR%\plugins\platforms\qwindows.dll" "release\platforms\"

if not exist "release\sqldrivers" mkdir "release\sqldrivers"
copy "%QTDIR%\plugins\sqldrivers\qsqlite.dll" "release\sqldrivers\"

echo.
echo Copying Oracle libraries (if available)...
if exist "C:\oracle\product\23ai\dbhomeFree\bin\oci.dll" (
    copy "C:\oracle\product\23ai\dbhomeFree\bin\oci.dll" "release\"
    echo Oracle OCI library copied
) else (
    echo Oracle OCI library not found - application will use SQLite
)

echo.
echo Creating database directory...
if not exist "release\data" mkdir "release\data"

echo.
echo Deployment completed successfully!
echo.
echo To run the application:
echo   cd build\release
echo   LogisticsApp.exe
echo.
pause
