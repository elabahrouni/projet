@echo off
REM Script de compilation pour le Système de Gestion Logistique
REM Windows Batch Script

echo ========================================
echo   Système de Gestion Logistique
echo   Script de compilation automatique
echo ========================================

REM Vérification de l'environnement Qt
if not defined QTDIR (
    echo ERREUR: Variable QTDIR non définie
    echo Veuillez configurer l'environnement Qt
    pause
    exit /b 1
)

echo Qt Directory: %QTDIR%

REM Création du répertoire de build
if not exist build mkdir build
cd build

echo.
echo ========================================
echo   Génération du Makefile avec qmake
echo ========================================

REM Génération du Makefile
%QTDIR%\bin\qmake.exe ..\LogisticsApp.pro -o Makefile

if %ERRORLEVEL% neq 0 (
    echo ERREUR: Échec de la génération du Makefile
    pause
    exit /b 1
)

echo Makefile généré avec succès

echo.
echo ========================================
echo   Compilation avec nmake/mingw32-make
echo ========================================

REM Détection du compilateur
if exist "%QTDIR%\bin\mingw32-make.exe" (
    echo Utilisation de MinGW
    %QTDIR%\bin\mingw32-make.exe
) else if exist "C:\Program Files (x86)\Microsoft Visual Studio\2019\Community\VC\Tools\MSVC\*\bin\Hostx64\x64\nmake.exe" (
    echo Utilisation de MSVC
    nmake
) else (
    echo ERREUR: Aucun compilateur détecté
    echo Veuillez installer MinGW ou Visual Studio
    pause
    exit /b 1
)

if %ERRORLEVEL% neq 0 (
    echo ERREUR: Échec de la compilation
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Compilation terminée avec succès!
echo ========================================

REM Copie des DLL Qt nécessaires
echo Copie des bibliothèques Qt...

copy "%QTDIR%\bin\Qt6Core.dll" . 2>nul
copy "%QTDIR%\bin\Qt6Gui.dll" . 2>nul
copy "%QTDIR%\bin\Qt6Widgets.dll" . 2>nul
copy "%QTDIR%\bin\Qt6Sql.dll" . 2>nul
copy "%QTDIR%\bin\Qt6Charts.dll" . 2>nul
copy "%QTDIR%\bin\Qt6PrintSupport.dll" . 2>nul

REM Copie des pilotes de base de données
if not exist sqldrivers mkdir sqldrivers
copy "%QTDIR%\plugins\sqldrivers\qsqloci.dll" sqldrivers\ 2>nul

REM Copie des plateformes
if not exist platforms mkdir platforms
copy "%QTDIR%\plugins\platforms\qwindows.dll" platforms\ 2>nul

echo.
echo ========================================
echo   Informations de build
echo ========================================

echo Exécutable: LogisticsApp.exe
echo Répertoire: %CD%
echo Date: %DATE% %TIME%

if exist LogisticsApp.exe (
    echo.
    echo L'application a été compilée avec succès!
    echo Vous pouvez maintenant lancer LogisticsApp.exe
    echo.
    echo Voulez-vous lancer l'application maintenant? (O/N)
    set /p choice=
    if /i "%choice%"=="O" (
        start LogisticsApp.exe
    )
) else (
    echo ERREUR: L'exécutable n'a pas été créé
    pause
    exit /b 1
)

cd ..
pause
