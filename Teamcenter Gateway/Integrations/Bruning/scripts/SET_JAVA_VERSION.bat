@echo off
setlocal enabledelayedexpansion

rem Store the original PATH variable
set "originalPath=%PATH%"
set "directoryToAdd=C:\SPLM\jdk-11"

rem Clear the current PATH variable
set "PATH="

rem Loop through each entry in the original PATH variable
for %%I in ("%originalPath:;=" "%") do (
    rem Check if the entry contains the unwanted path
    set "pathEntry=%%~I"
    set "unwantedPath=C:\Program Files (x86)\Common Files\Oracle\Java\javapath"
    if "!unwantedPath!" == "!pathEntry!" (
        rem If it contains the unwanted path, skip adding it back to the PATH variable
        echo Skipping: %%I
    ) else (
        rem If it doesn't contain the unwanted path, add it back to the PATH variable
        set "PATH=!PATH!;%%I"
    )
)
rem Remove leading semicolon if it exists
if not "!PATH!"=="" (
    set "PATH=!PATH:~1!"
)

set "PATH=%PATH%;%directoryToAdd%"

rem Update the system PATH variable using PowerShell
powershell -Command "Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment' -Name PATH -Value '!PATH!'"


echo Updated PATH variable:
echo %PATH%