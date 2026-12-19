-- Launch Services sends an open-documents event when posting. A click
-- launches the applet normally and only opens the latest report.
on open documentsToOpen
    set messageFile to item 1 of documentsToOpen
    set messageText to read messageFile as «class utf8»
    repeat with headline in paragraphs of messageText
        if headline is not "" then
            display notification (contents of headline) with title "Package audit" subtitle "Open for latest results and suggested fixes"
        end if
    end repeat
end open

on run
    set reportPath to POSIX path of (path to library folder from user domain) & "Logs/package-audit/latest.txt"
    do shell script "/usr/bin/open -a TextEdit " & quoted form of reportPath
end run
