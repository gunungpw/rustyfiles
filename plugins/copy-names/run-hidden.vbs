' Run copy-names under a hidden shell, so no terminal window ever appears.
' wscript.exe itself has no console, and the child process is started with
' window style 0 (hidden).
'
' Usage (what the rustyfiles quick command runs; engine optional):
'   wscript.exe //B //Nologo run-hidden.vbs [ps|nu] {selection}
' A first argument of exactly "nu" selects Nushell (copy-names.nu beside
' this file); anything else — including no engine argument, as older
' commands have — selects PowerShell (copy-names.ps1). Selected paths are
' absolute, so they never collide with the engine word. Every remaining
' argument is a selected path, forwarded quoted. The scripts' own folder is
' found from this file's path, so the set can live anywhere together.
Option Explicit

Dim here, shell, cmd, i, first, startAt
here = Left(WScript.ScriptFullName, InStrRev(WScript.ScriptFullName, "\"))

first = ""
If WScript.Arguments.Count > 0 Then first = LCase(WScript.Arguments(0))

startAt = 0
If first = "nu" Then
    cmd = "nu.exe """ & here & "copy-names.nu"""
    startAt = 1
Else
    If first = "ps" Then startAt = 1
    cmd = "powershell.exe -NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -File """ & here & "copy-names.ps1"""
End If

For i = startAt To WScript.Arguments.Count - 1
    cmd = cmd & " """ & WScript.Arguments(i) & """"
Next

Set shell = CreateObject("WScript.Shell")
shell.Run cmd, 0, True
