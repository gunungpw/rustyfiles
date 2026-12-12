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

1. Keep this folder (both files together) somewhere stable (the command
   below needs the .vbs's absolute path) — for example copy `plugins/copy-names` to
   `%LOCALAPPDATA%\rustyfiles\plugins\copy-names\`.
2. In rustyfiles, open Settings and search for **Custom commands**
   (`Özel komutlar`), then add a new command with exactly these fields:

   | Field | Value |
   |---|---|
   | Label | `Copy names` |
   | Program | `wscript.exe` |
   | Arguments | `//B //Nologo "C:\path\to\run-hidden.vbs" {selection}` |
   | Tooltip | `Copy selected names, one per line` |
   | In menu | off — turns it into a labeled toolbar button (on puts it in the toolbar's commands menu instead) |

   Replace `C:\path\to\run-hidden.vbs` with the real absolute path from
   step 1, keeping the quotes if the path has spaces. `run-hidden.vbs` starts
   PowerShell hidden (`wscript.exe` itself has no console, and the child is
   started with a hidden window style), so no terminal window appears when
   the command runs — calling `powershell.exe` directly would flash one,
   especially with Windows Terminal as the default terminal host. Keep the
   two files together in the same folder; the .vbs finds `copy-names.ps1`
   beside itself. `-ExecutionPolicy Bypass` (inside the .vbs) lets the script
   run without changing the machine-wide policy. The label is yours to
   localize — only Program and Arguments must stay as shown.

## Nushell instead of PowerShell

If you use Nushell, the same plugin works with `copy-names.nu` in place of
the PowerShell script. The hidden host (`run-hidden.vbs`) picks the engine
from its first argument — `nu` for Nushell, anything else (including no
engine argument, as older commands have) for PowerShell — so only the
Arguments field changes; Program stays `wscript.exe`:

```
//B //Nologo "C:\path\to\run-hidden.vbs" nu {selection}
```

`nu.exe` is found on PATH, so Nushell must be installed and on PATH. Inside
the script the clipboard is set through PowerShell's `Set-Clipboard` (the
text travels in an environment variable): Nushell has no clipboard command,
and Windows' `clip.exe` mangles non-ASCII names through the OEM codepage.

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
