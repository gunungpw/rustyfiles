# Copy names plugin (quick command)

Copies the **names** of the selected files and folders — name only, no paths —
as multiline text (one name per line, CRLF, in the order the items are shown),
so the list can be pasted into any other application: Notepad, Word, a chat, a
script, ...

```
PT QMB New Energy Material
PT Staedtler Indonesia
PT Suzuki Indomobil Motor
```

This is a plugin in rustyfiles' add-on sense: a separate script the app runs,
not code built into it. It uses a **quick command** (a user-defined pinned
command) with the `{selection}` placeholder, which passes every selected path
as a separate argument.

## Install

1. Keep this folder somewhere stable (the command below needs the script's
   absolute path) — for example copy `plugins/copy-names` to
   `%LOCALAPPDATA%\rustyfiles\plugins\copy-names\`.
2. In rustyfiles, open Settings and search for **Custom commands**
   (`Özel komutlar`), then add a new command with exactly these fields:

   | Field | Value |
   |---|---|
   | Label | `Copy names` |
   | Program | `powershell.exe` |
   | Arguments | `-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "C:\path\to\copy-names.ps1" {selection}` |
   | Tooltip | `Copy selected names, one per line` |
   | In menu | off — turns it into a labeled toolbar button (on puts it in the toolbar's commands menu instead) |

   Replace `C:\path\to\copy-names.ps1` with the real absolute path of the
   script from step 1, keeping the quotes if the path has spaces.
   `-ExecutionPolicy Bypass` lets this one script run without changing the
   machine-wide policy; `-WindowStyle Hidden` keeps PowerShell's window from
   flashing. The label is yours to localize — only Program and Arguments must
   stay as shown.

## Use

Select one or more files/folders in the file list, then click **Copy names**
(or pick it from the toolbar commands menu). Paste anywhere with Ctrl+V.

- Works for files and folders mixed; extensions stay (these are the real names).
- Order is the order the items are shown in the list.
- Duplicate names (same name from different folders, e.g. in search results)
  are kept — one line per selected item.
- With nothing selected the command does not run (rustyfiles asks you to
  select files first).

## Run it by hand

```powershell
.\copy-names.ps1 "C:\docs\a.txt" "C:\docs\b folder"
```

## Uninstall

Delete the quick command in Settings → Custom commands, then delete the
`copy-names` folder. Nothing else was changed in rustyfiles.
