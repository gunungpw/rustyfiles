# Copy the names of the selected files and folders as multiline text, so they
# can be pasted into any other application (Notepad, Word, a chat, ...).
#
# Intended to be run by a rustyfiles quick command through run-hidden.vbs
# (wscript.exe, so no terminal window appears), which passes every selected
# path as a separate argument ({selection}). It can also be run by hand:
#   .\copy-names.ps1 "C:\docs\a.txt" "C:\docs\b folder"
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Paths
)

if (-not $Paths -or $Paths.Count -eq 0) { exit 0 }

$names = foreach ($path in $Paths) {
    $leaf = Split-Path -Leaf $path
    # a drive root ("C:\") has no leaf; keep the root itself instead of a blank line
    if ([string]::IsNullOrEmpty($leaf)) { $path.TrimEnd('\') } else { $leaf }
}

Set-Clipboard -Value ($names -join "`r`n")
