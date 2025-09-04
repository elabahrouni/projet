@echo off
REM Enhanced Build Script for Logistics Management System
REM Includes comprehensive error checking and dependency handling
REM Supports Oracle QOCI and SQLite fallback

echo.
echo ==========================================
echo   Logistics Management System
echo   Enhanced Build Script (v2.0)
echo ==========================================

REM Store current directory
set "INITIAL_DIR=%CD%"

echo Build started at: %DATE% %TIME%
echo Working directory: %INITIAL_DIR%

REM ==========================================
REM Environment Check Section
REM ==========================================

if not defined QTDIR (
    echo [ERROR] QTDIR environment variable not found!
    echo Please set QTDIR to point to your Qt installation directory.
    echo Example: set QTDIR=C:\Qt\6.7.3\mingw_64
    echo.
    echo Current environment variables:
    set Qt
    pause
    exit /b 1
)

echo [INFO] Qt Directory found: %QTDIR%

REM Verify Qt installation
if not exist "%QTDIR%\bin\qmake.exe" (
    echo [ERROR] qmake.exe not found in %QTDIR%\bin\
    echo Please check your Qt installation
    pause
    exit /b 1
)

REM Check for compilers
set "USE_MAKE="
set "COMPILER_TYPE="

if exist "%QTDIR%\bin\mingw32-make.exe" (
    set "USE_MAKE=%QTDIR%\bin\mingw32-make.exe"
    set "COMPILER_TYPE=MinGW"
) else if exist "%QTDIR%\bin\qmake.exe" (
    REM Try generic make commands
    where nmake >nul 2>&1
    if %ERRORLEVEL% equ 0 (
        set "USE_MAKE=nmake"
        set "COMPILER_TYPE=MSVC (nmake)"
    ) else (
        where make >nul 2>&1
        if %ERRORLEVEL% equ 0 (
            set "USE_MAKE=make"
            set "COMPILER_TYPE=Generic Make"
        ) else (
            echo [ERROR] No suitable make command found!
            echo Please install MinGW or Visual Studio Build Tools
            pause
            exit /b 1
        )
    )
) else (
    echo [ERROR] Could not determine compiler type
    pause
    exit /b 1
)

echo [INFO] Using compiler: %COMPILER_TYPE%
echo [INFO] Make command: %USE_MAKE%

REM ==========================================
REM Build Preparation Section
REM ==========================================

echo.
echo ==========================================
echo   Build Preparation
echo ==========================================

REM Create build directory if not exists
if not exist build (
    echo [INFO] Creating build directory
    mkdir build
    if errorlevel 1 (
        echo [ERROR] Failed to create build directory
        pause
        exit /b 1
    )
) else (
    echo [INFO] Cleaning existing build files
    cd build
    if exist Makefile del /Q Makefile* 2>nul
    if exist *.o del /Q *.o 2>nul
    if exist *.cpp del /Q *.cpp 2>nul
    if exist *.exe del /Q *.exe 2>nul
    if exist *.dll del /Q *.dll 2>nul
    cd ..
)

cd build
echo [INFO] Working in: %CD%

REM ==========================================
REM qmake Section
REM ==========================================

echo.
echo ==========================================
echo   Running qmake
echo ==========================================

echo [INFO] Generating Makefile with qmake...
"%QTDIR%\bin\qmake.exe" ..\LogisticsApp.pro -o Makefile

if %ERRORLEVEL% neq 0 (
    echo [ERROR] qmake failed with error code %ERRORLEVEL%
    echo Check for syntax errors in LogisticsApp.pro
    cd ..
    pause
    exit /b 1
)
echo [SUCCESS] Makefile generated successfully

REM ==========================================
REM Compilation Section
REM ==========================================

echo.
echo ==========================================
echo   Compiling Application
echo ==========================================

echo [INFO] Starting compilation...
%USE_MAKE%

if %ERRORLEVEL% neq 0 (
    echo [ERROR] Compilation failed with error code %ERRORLEVEL%
    echo Check for compilation errors in the output above
    cd ..
    pause
    exit /b 1
)
echo [SUCCESS] Compilation completed successfully

REM ==========================================
REM Dependency Copying Section
REM ==========================================

echo.
echo ==========================================
echo   Copying Dependencies
echo ==========================================

set "COPY_SUCCESS=true"

REM Core Qt DLLs
echo [INFO] Copying core Qt DLLs...
set "CORE_DLLS=Qt6Core.dll Qt6Gui.dll Qt6Widgets.dll Qt6Sql.dll Qt6Charts.dll Qt6PrintSupport.dll Qt6Network.dll"

for %%f in (%CORE_DLLS%) do (
    if exist "%QTDIR%\bin\%%f" (
        copy "%QTDIR%\bin\%%f" . >nul 2>&1
        if !ERRORLEVEL! neq 0 (
            echo [ERROR] Failed to copy %%f
            set "COPY_SUCCESS=false"
        ) else (
            echo [OK] %%f
        )
    ) else (
        echo [WARNING] %%f not found in Qt installation
    )
)

REM Compiler runtime DLLs
echo.
echo [INFO] Copying compiler runtime DLLs...

REM MinGW runtime
if exist "%QTDIR%\bin\libgcc_s_seh-1.dll" (
    copy "%QTDIR%\bin\libgcc_s_seh-1.dll" . >nul 2>&1
    copy "%QTDIR%\bin\libstdc++-6.dll" . >nul 2>&1
    copy "%QTDIR%\bin\libwinpthread-1.dll" . >nul 2>&1
    echo [OK] MinGW runtime DLLs copied
) else (
    REM For MSVC, compiler runtime is usually system-installed
    REM or handled by vcredist executables
    echo [INFO] Using system compiler runtime (MSVC or other)
)

REM Platform plugins
echo.
echo [INFO] Setting up platform plugins...
if not exist platforms mkdir platforms

if exist "%QTDIR%\plugins\platforms\qwindows.dll" (
    copy "%QTDIR%\plugins\platforms\qwindows.dll" platforms\ >nul 2>&1
    if exist "%QTDIR%\plugins\platforms\qminimal.dll" (
        copy "%QTDIR%\plugins\platforms\qminimal.dll" platforms\ >nul 2>&1
    )
    echo [OK] Platform plugins copied
) else (
    echo [WARNING] Platform plugins not found
)

REM SQL drivers
echo.
echo [INFO] Setting up database drivers...
if not exist sqldrivers mkdir sqldrivers

REM Generic SQL driver DLL
copy "%QTDIR%\bin\Qt6Sql.dll" . >nul 2>&1

REM Oracle driver (if available)
if exist "%QTDIR%\plugins\sqldrivers\qsqloci.dll" (
    copy "%QTDIR%\plugins\sqldrivers\qsqloci.dll" sqldrivers\ >nul 2>&1
    echo [OK] Oracle SQL driver copied
) else (
    echo [WARNING] Oracle driver not found - Oracle support disabled
)

REM SQLite driver (essential)
if exist "%QTDIR%\plugins\sqldrivers\qsqlite.dll" (
    copy "%QTDIR%\plugins\sqldrivers\qsqlite.dll" sqldrivers\ >nul 2>&1
    echo [OK] SQLite SQL driver copied
) else (
    echo [WARNING] SQLite driver not found
)

REM Additional plugins (if available)
REM KMS integration plugins for Qt6Charts if needed
if exist "%QTDIR%\bin\Qt6OpenGL.dll" (
    copy "%QTDIR%\bin\Qt6OpenGL.dll" . >nul 2>&1
)
if exist "%QTDIR%\bin\Qt6OpenGLWidgets.dll" (
    copy "%QTDIR%\bin\Qt6OpenGLWidgets.dll" . >nul 2>&1
)

REM ==========================================
REM Build Verification Section
REM ==========================================

echo.
echo ==========================================
echo   Build Verification
echo ==========================================

set "BUILD_SUCCESS=true"

if not exist LogisticsApp.exe (
    echo [ERROR] Executable LogisticsApp.exe was not created
    set "BUILD_SUCCESS=false"
) else (
    echo [SUCCESS] Executable created: LogisticsApp.exe
    for %%A in (LogisticsApp.exe) do echo [INFO] File size: %%~zA bytes
)

echo.
echo [INFO] Verifying Qt6Core.dll...
if not exist Qt6Core.dll (
    echo [ERROR] Qt6Core.dll not found - application will not run
    set "BUILD_SUCCESS=false"
) else (
    echo [OK] Qt6Core.dll present
)

echo.
echo [INFO] Verifying SQLite driver...
if not exist sqldrivers\qsqlite.dll (
    echo [WARNING] SQLite driver not found - application may fallback to SQLite but with warnings
) else (
    echo [OK] SQLite driver present
)

echo.
echo [INFO] Verifying platform plugins...
if not exist platforms\qwindows.dll (
    echo [WARNING] Platform plugins not found - UI may not display properly
) else (
    echo [OK] Platform plugins present
)

REM ==========================================
REM Build Summary Section
REM ==========================================

echo.
echo ==========================================
echo   BUILD SUMMARY
echo ==========================================
echo Qt Version: %QTDIR%
echo Compiler: %COMPILER_TYPE%
echo Build Directory: %CD%
echo Timestamp: %DATE% %TIME%

if "%BUILD_SUCCESS%"=="true" (
    echo.
    echo ============================
    echo   ✅ BUILD SUCCESSFUL
    echo ============================
    echo The application has been built successfully!
    echo Run LogisticsApp.exe to start the application.
    echo.
    echo To run the application:
    echo cd build
    echo LogisticsApp.exe
    echo.
    goto :launch_prompt
) else (
    echo.
    echo ============================
    echo   ❌ BUILD FAILED
    echo ============================
    echo There were errors during the build process.
    echo Please review the error messages above.
    echo.
    goto :end
)

:launch_prompt
echo Would you like to launch the application now? (Y/N)
set /p choice=
if /i "%choice%"=="Y" goto :launch
if /i "%choice%"=="y" goto :launch
goto :end

:launch
echo.
echo ==========================================
echo   Launching Application
echo ==========================================
start LogisticsApp.exe
echo Application launched. Check the separate window.
goto :end

:end
cd "%INITIAL_DIR%"
echo.
echo Build script finished.
pause
goto :eof