# Copy the names of the selected files and folders as multiline text, so they
# can be pasted into any other application (Notepad, Word, a chat, ...).
#
# Nushell variant of copy-names.ps1. Intended to be run by a rustyfiles quick
# command through run-hidden.vbs (wscript.exe, so no terminal window appears),
# which passes every selected path as a separate argument ({selection}).
# It can also be run by hand:
#   nu copy-names.nu "C:\docs\a.txt" "C:\docs\b folder"
def main [...paths: string] {
    if ($paths | is-empty) { return }

    let names = $paths | each {|p|
        let leaf = ($p | path basename)
        # a drive root ("C:\") has no basename; keep the root itself instead of a blank line
        if ($leaf | is-empty) { $p | str trim --right --char '\' } else { $leaf }
    }

    # Nushell has no clipboard command. clip.exe would mangle non-ASCII names
    # (it reads stdin in the OEM codepage), so PowerShell owns the clipboard;
    # the text travels in an environment variable, never on a command line.
    $env.RF_COPY_NAMES_TEXT = ($names | str join "\r\n")
    ^powershell.exe -NoProfile -NonInteractive -WindowStyle Hidden -Command 'Set-Clipboard -Value $env:RF_COPY_NAMES_TEXT'
}
