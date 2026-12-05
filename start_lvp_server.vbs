Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

' Run from a writable directory (avoid C:\Windows\System32)
sh.CurrentDirectory = sh.ExpandEnvironmentStrings("%USERPROFILE%")

' Locate lvp_server.py next to this script
script = fso.BuildPath(fso.GetParentFolderName(WScript.ScriptFullName), "lvp_server.py")

sh.Run """python"" """ & script & """", 0, False
