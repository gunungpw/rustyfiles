' Run copy-names.ps1 under a hidden PowerShell, so no terminal window ever
' appears. wscript.exe itself has no console, and the child process is
' started with window style 0 (hidden).
'
' Usage (what the rustyfiles quick command runs):
'   wscript.exe //B //Nologo run-hidden.vbs {selection}
' Every argument after the script name is a selected path, forwarded
' quoted to copy-names.ps1 beside this file. The script's own folder is
' found from this file's path, so the pair can live anywhere together.
Option Explicit

Dim here, ps1, shell, cmd, i
here = Left(WScript.ScriptFullName, InStrRev(WScript.ScriptFullName, "\"))
ps1 = here & "copy-names.ps1"

cmd = "powershell.exe -NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -File """ & ps1 & """"
For i = 0 To WScript.Arguments.Count - 1
    cmd = cmd & " """ & WScript.Arguments(i) & """"
Next

Set shell = CreateObject("WScript.Shell")
shell.Run cmd, 0, True
