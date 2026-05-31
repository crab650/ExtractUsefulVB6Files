@echo off
goto :MAIN

中文註解：
這個批次檔用來從舊 VB6 專案資料夾中，抽取分析有用的檔案。
執行後會要求使用者輸入來源資料夾與目標資料夾。
程式會遞迴掃描來源資料夾與所有子資料夾。
只會複製白名單中的 VB6 原始碼、資料庫、設定檔、元件參考與文件。
不會複製 exe、暫存檔、圖片、影片、壓縮檔等無關檔案。
複製時會保留原始資料夾結構。
優先使用 robocopy；如果系統沒有 robocopy，會自動改用 xcopy 備援。

:MAIN
setlocal EnableExtensions EnableDelayedExpansion

echo.
echo === Useful VB6 File Extractor ===
echo.

rem Ask the user for the source folder path.
set "SOURCE_DIR="
set /p "SOURCE_DIR=Source folder path: "

rem Remove surrounding double quotes if the user pasted a quoted path.
set "SOURCE_DIR=%SOURCE_DIR:"=%"

if not defined SOURCE_DIR (
    echo.
    echo [ERROR] Source folder path is empty.
    pause
    exit /b 1
)

if not exist "%SOURCE_DIR%\" (
    echo.
    echo [ERROR] Source folder does not exist: %SOURCE_DIR%
    pause
    exit /b 1
)

rem Ask the user for the target folder path.
set "TARGET_DIR="
set /p "TARGET_DIR=Target folder path: "

rem Remove surrounding double quotes if the user pasted a quoted path.
set "TARGET_DIR=%TARGET_DIR:"=%"

if not defined TARGET_DIR (
    echo.
    echo [ERROR] Target folder path is empty.
    pause
    exit /b 1
)

rem Create the target folder automatically if it does not exist.
if not exist "%TARGET_DIR%\" (
    echo.
    echo Creating target folder: %TARGET_DIR%
    mkdir "%TARGET_DIR%"
    if errorlevel 1 (
        echo.
        echo [ERROR] Failed to create target folder.
        pause
        exit /b 1
    )
)

rem File extension whitelist for useful VB6 project analysis files.
set "FILE_PATTERNS=*.vbp *.frm *.frx *.bas *.cls *.res *.ctl *.ctx *.dob *.pag *.dsr *.mdb *.accdb *.sql *.bak *.mdf *.ldf *.ini *.config *.xml *.udl *.ocx *.dll *.tlb *.txt *.doc *.docx *.xls *.xlsx *.pdf *.md"

echo.
echo Source: %SOURCE_DIR%
echo Target: %TARGET_DIR%
echo.

rem Prefer robocopy. If it is unavailable, use xcopy fallback.
where robocopy >nul 2>nul
if not errorlevel 1 (
    call :CopyWithRoboCopy
) else (
    call :CopyWithXCopy
)

echo.
echo === Copy completed ===
echo Output folder:
echo %TARGET_DIR%
echo.
pause
exit /b 0

:CopyWithRoboCopy
echo Using robocopy...
echo.

rem /S   Copy subfolders, but skip empty folders.
rem /R:1 Retry once on copy failure.
rem /W:1 Wait one second between retries.
rem /FP  Show full file paths so the current copied file is visible.
rem /NDL Hide directory list to reduce noise.
rem /NJH Hide job header.
rem /NJS Hide job summary.
robocopy "%SOURCE_DIR%" "%TARGET_DIR%" %FILE_PATTERNS% /S /R:1 /W:1 /FP /NDL /NJH /NJS

rem Robocopy exit codes 0-7 usually mean success or non-fatal differences.
if errorlevel 8 (
    echo.
    echo [WARNING] Robocopy reported possible copy errors. Check the messages above.
)
exit /b 0

:CopyWithXCopy
echo Robocopy was not found. Falling back to xcopy...
echo.

rem Xcopy is used file by file so the whitelist and folder structure are preserved.
pushd "%SOURCE_DIR%" >nul
set "SOURCE_ROOT=%CD%"

for /r "%SOURCE_ROOT%" %%F in (*) do (
    call :IsUsefulExtension "%%~xF"
    if "!IS_USEFUL!"=="1" (
        set "FULL_FILE=%%~fF"
        set "REL_FILE=!FULL_FILE:%SOURCE_ROOT%\=!"
        set "DEST_FILE=%TARGET_DIR%\!REL_FILE!"
        for %%D in ("!DEST_FILE!") do set "DEST_FOLDER=%%~dpD"

        if not exist "!DEST_FOLDER!" mkdir "!DEST_FOLDER!" >nul 2>nul

        echo Copying: %%~fF
        xcopy "%%~fF" "!DEST_FILE!" /Y /I >nul
    )
)
popd >nul
exit /b 0

:IsUsefulExtension
rem Check whether the current file extension is in the whitelist.
set "IS_USEFUL=0"
set "EXT=%~1"

for %%E in (
    .vbp .frm .frx .bas .cls .res .ctl .ctx .dob .pag .dsr
    .mdb .accdb .sql .bak .mdf .ldf
    .ini .config .xml .udl
    .ocx .dll .tlb
    .txt .doc .docx .xls .xlsx .pdf .md
) do (
    if /I "%EXT%"=="%%E" set "IS_USEFUL=1"
)
exit /b 0
