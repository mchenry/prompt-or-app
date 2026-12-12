-- Prompt launcher: double-click to start a new Claude session that follows the prompt file in the
-- folder this app sits in, with a first message ready to send. Works for any prompt: copy the app
-- into a folder with a prompt file, and rename the app to suit (e.g. "Ask the Advisor").
-- Built by launcher/build.sh; the real work is in open-prompt.sh.

on run
	set appPath to POSIX path of (path to me)
	set folderPath to do shell script "dirname " & quoted form of appPath
	set appName to do shell script "basename " & quoted form of appPath & " .app"
	set opener to POSIX path of (path to resource "open-prompt.sh")
	try
		do shell script "/bin/bash " & quoted form of opener & " " & quoted form of folderPath
	on error errText number errNum
		if errNum is 3 then
			set choice to button returned of (display dialog "To use this, you need the Claude desktop app." & return & return & "Install it from claude.ai/download, then double-click this again." buttons {"Cancel", "Get Claude"} default button "Get Claude" with title appName)
			if choice is "Get Claude" then open location "https://claude.ai/download"
		else if errNum is 4 or errNum is 5 then
			display dialog errText buttons {"OK"} default button "OK" with title appName
		else
			display dialog "Couldn't open Claude: " & errText buttons {"OK"} default button "OK" with title appName
		end if
	end try
end run
