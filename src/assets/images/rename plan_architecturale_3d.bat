@echo off
setlocal enabledelayedexpansion

:: Define variables
set "logfile=rename_log.txt"
set "old_word=plan_architecturale_3d-"
set "new_word=Plan architecturale 3D "

:: Initialize the log file
echo Renaming log - %date% %time% > "%logfile%"
echo ========================================= >> "%logfile%"

:: Loop through files in the current directory
for %%f in (*%old_word%*) do (
    :: Get the original filename
    set "original=%%f"
    
    :: Replace old word with new word in filename
    set "renamed=!original:%old_word%=%new_word%!"

    :: Rename the file
    ren "%%f" "!renamed!"
    
    :: Log the operation
    echo Renamed: "%%f" -> "!renamed!" >> "%logfile%"
)

:: End script
echo Renaming complete. Log saved as "%logfile%".
pause
