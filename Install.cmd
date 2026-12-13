@echo off
rem Installs Mandy Love. Drag your runner's folder (or its exe) onto this script, or run it and paste the path.
rem It finds the right way in, in this order:
rem   1. VODKA (vodka.exe): copies mod\mandy-love.asi into its native mods folder;
rem   2. VISE installed there (vise_core.dll): copies mod\mandy-love.asi into its plugins folder;
rem   3. a larp runner (larp.exe: LarpCity, CNF, GIMZZY/Causeway, larp-amd...): copies mod\winmm.dll next to larp.exe;
rem   4. Darner (darner.exe): copies mod\mandy-love.asi as mandy-love.dll into %LOCALAPPDATA%\darner\mods.
rem Nothing else is changed. To remove the mod, read "Removing the mod" in README.md first.
setlocal
set "MOD=%~dp0mod"
if not exist "%MOD%\winmm.dll" goto nofile
if not exist "%MOD%\mandy-love.asi" goto nofile

set "WHERE=%~1"
if not defined WHERE goto ask
goto find

:ask
echo.
echo Where is your runner? Paste the path of its folder (the one with its exe, or its bin folder)
echo and press Enter. You can also drag the folder onto this script instead.
echo.
set /p "WHERE=runner folder: "
if not defined WHERE goto nowhere

:find
set "WHERE=%WHERE:"=%"
if /i "%WHERE:~-4%"==".exe" for %%F in ("%WHERE%") do set "WHERE=%%~dpF"
if "%WHERE:~-1%"=="\" set "WHERE=%WHERE:~0,-1%"

rem 1. VODKA's native loader loads .asi files from mods\ before the game starts.
if exist "%WHERE%\vodka.exe" (
    if not exist "%WHERE%\mods" mkdir "%WHERE%\mods"
    copy /y "%MOD%\mandy-love.asi" "%WHERE%\mods\mandy-love.asi" >nul || goto nocopy
    set "DONE=%WHERE%\mods\mandy-love.asi"
    set "HOW=in VODKA's native mods folder"
    goto done
)
rem 2. VISE, beside the runner's exe (CNF and GIMZZY have it in bin\).
for %%D in ("%WHERE%" "%WHERE%\bin") do if exist "%%~D\vise_core.dll" (
    if not exist "%%~D\plugins" mkdir "%%~D\plugins"
    copy /y "%MOD%\mandy-love.asi" "%%~D\plugins\mandy-love.asi" >nul || goto nocopy
    set "DONE=%%~D\plugins\mandy-love.asi"
    set "HOW=as a VISE plugin"
    goto done
)
rem 3. A larp runner.
for %%D in ("%WHERE%" "%WHERE%\bin") do if exist "%%~D\larp.exe" (
    copy /y "%MOD%\winmm.dll" "%%~D\winmm.dll" >nul || goto nocopy
    set "DONE=%%~D\winmm.dll"
    set "HOW=as winmm.dll next to larp.exe"
    goto done
)
rem 4. Darner: its mods folder (DARNER_HOME if set).
for %%D in ("%WHERE%" "%WHERE%\bin") do if exist "%%~D\darner.exe" (
    set "MODS=%LOCALAPPDATA%\darner\mods"
    if defined DARNER_HOME set "MODS=%DARNER_HOME%\mods"
    goto darner
)
goto nowhere

:darner
if not exist "%MODS%" mkdir "%MODS%"
copy /y "%MOD%\mandy-love.asi" "%MODS%\mandy-love.dll" >nul || goto nocopy
set "DONE=%MODS%\mandy-love.dll"
set "HOW=in Darner's mods folder"
goto done

:done
echo.
echo Installed %HOW%:
echo   %DONE%
echo.
echo Start the game as usual: Lucia is Mandy. The log, protagonist-swap.log, is next to that file.
if /i "%HOW%"=="in VODKA's native mods folder" echo In VODKA, enable Mandy Love under Mods and make sure native mods are enabled.
echo.
pause
exit /b 0

:nofile
echo.
echo The mod files are not next to this script (mod\winmm.dll and mod\mandy-love.asi).
echo Download or unzip the whole repository first, then run this again from that folder.
echo.
pause
exit /b 1

:nowhere
echo.
if defined WHERE echo No runner this script knows was found there:
if defined WHERE echo   %WHERE%
if not defined WHERE echo No folder was given.
echo It looks for vodka.exe, VISE (vise_core.dll), larp.exe or darner.exe, in that folder or its bin folder.
echo Other runners: install VISE (github.com/letilav0/VISE) into the runner first, then run this again.
echo.
pause
exit /b 1

:nocopy
echo.
echo Could not copy the mod there. If the game is running, close it and run this again.
echo.
pause
exit /b 1
