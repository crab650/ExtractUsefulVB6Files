# ExtractUsefulVB6Files 使用說明 / User Guide

## 為什麼需要這個工具 / Why This Tool Exists

許多 VB6 舊專案資料夾經過多年維護後，常常混在一起包含原始碼、元件、資料庫、文件、執行檔、圖片、影片、壓縮檔、暫存檔與備份檔。  
在做系統盤點、程式分析、移轉評估、重構、交接或備份時，通常不需要把整個資料夾完整複製，因為裡面可能有大量無關或過大的檔案。

`ExtractUsefulVB6Files.bat` 的目的，是快速抽取對 VB6 舊專案分析有用的檔案，排除 `.exe`、圖片、影片、壓縮檔與其他無關檔案，並保留原始資料夾結構，方便後續整理與分析。

Many legacy VB6 project folders contain a mix of source code, components, databases, documents, executables, images, videos, archives, temporary files, and old backups.  
When doing system inventory, code analysis, migration assessment, refactoring, handover, or backup preparation, copying the entire folder is often unnecessary and may include many unrelated or large files.

`ExtractUsefulVB6Files.bat` helps extract only the files that are useful for VB6 legacy project analysis, while excluding files such as `.exe`, images, videos, archives, and other unrelated files. It also preserves the original folder structure for easier review.

## 功能 / Features

- 遞迴掃描來源資料夾與所有子資料夾。
- 只複製白名單副檔名。
- 保留原始資料夾結構。
- 目標資料夾不存在時會自動建立。
- 複製過程會顯示正在處理的檔案。
- 優先使用 `robocopy`，如果沒有 `robocopy`，自動改用 `xcopy`。

- Recursively scans the source folder and all subfolders.
- Copies only whitelisted file extensions.
- Preserves the original folder structure.
- Creates the target folder automatically if it does not exist.
- Shows the files being copied during execution.
- Uses `robocopy` first, and falls back to `xcopy` if `robocopy` is unavailable.

## 使用方式 / How To Use

1. 在 Windows 檔案總管中找到 `ExtractUsefulVB6Files.bat`
2. 直接雙擊執行
3. 先輸入來源資料夾路徑，然後按 `Enter`
4. 再輸入目標資料夾路徑，然後按 `Enter`
5. 等待複製完成
6. 看到 `Press any key to continue . . .` 時，按任意鍵關閉視窗

1. Find `ExtractUsefulVB6Files.bat` in Windows File Explorer.
2. Double-click it to run.
3. Enter the source folder path, then press `Enter`.
4. Enter the target folder path, then press `Enter`.
5. Wait for the copy process to finish.
6. When you see `Press any key to continue . . .`, press any key to close the window.

也可以在命令提示字元中執行：

You can also run it from Command Prompt:

```bat
ExtractUsefulVB6Files.bat
```

## 輸入範例 / Input Example

```text
Source folder path: C:\OldProjects\VB6System
Target folder path: D:\VB6_Extracted
```

如果路徑有空白，可以輸入雙引號：

If the path contains spaces, you can use double quotes:

```text
Source folder path: "C:\Old Projects\VB6 System"
Target folder path: "D:\VB6 Extracted"
```

程式會自動移除前後雙引號。

The script automatically removes surrounding double quotes.

## 會複製的檔案 / Files That Will Be Copied

### VB6 原始碼 / VB6 Source Code

`.vbp`, `.frm`, `.frx`, `.bas`, `.cls`, `.res`, `.ctl`, `.ctx`, `.dob`, `.pag`, `.dsr`

### 資料庫 / Databases

`.mdb`, `.accdb`, `.sql`, `.bak`, `.mdf`, `.ldf`

### 設定檔 / Configuration Files

`.ini`, `.config`, `.xml`, `.udl`

### 元件參考 / Component References

`.ocx`, `.dll`, `.tlb`

### 文件 / Documents

`.txt`, `.doc`, `.docx`, `.xls`, `.xlsx`, `.pdf`, `.md`

## 不會複製的檔案 / Files That Will Not Be Copied

不在白名單內的檔案都不會被複製，例如：

Files not included in the whitelist will not be copied, for example:

`.exe`, `.tmp`, `.log`, `.jpg`, `.png`, `.gif`, `.mp4`, `.zip`, `.rar`, `.7z`

## 複製方式 / Copy Method

程式會優先使用 Windows 內建的 `robocopy`。

The script uses Windows built-in `robocopy` first.

如果系統找不到 `robocopy`，會自動改用 `xcopy` 備援版本。

If `robocopy` is not available, it automatically falls back to `xcopy`.

## 注意事項 / Notes

- 如果目標資料夾不存在，程式會自動建立。
- 目標資料夾中若已存在同名檔案，可能會被覆蓋。
- 複製時會顯示目前正在處理的檔案。
- 空資料夾不一定會被複製，因為此工具主要目的是抽取有用檔案。
- 建議不要把目標資料夾設定在來源資料夾裡面，避免掃描時產生混淆。

- If the target folder does not exist, the script creates it automatically.
- If a file with the same name already exists in the target folder, it may be overwritten.
- The script shows the files being copied during execution.
- Empty folders may not be copied because the main purpose is to extract useful files.
- Do not place the target folder inside the source folder, to avoid confusing the scan result.

## 完成訊息 / Completion Message

複製完成後，畫面會顯示：

After the copy process finishes, the screen shows:

```text
=== Copy completed ===
Output folder:
your target folder path
```
