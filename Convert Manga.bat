@echo off
rem Double-click this file. The program itself is in the "app" folder; this only starts it.
rem Your manga folders sit beside this file (or in a "mangas" folder beside it), and the
rem PDFs are written beside it too, exactly as before.
for %%I in ("%~dp0.") do set "TOP=%%~fI"
if not defined MANGA_ROOT if exist "%TOP%\mangas\" set "MANGA_ROOT=%TOP%\mangas"
if not defined MANGA_ROOT set "MANGA_ROOT=%TOP%"
if not defined MANGA_OUTPUT set "MANGA_OUTPUT=%TOP%\_Chunked_Apple_Books_PDFs"
call "%~dp0app\Convert Manga.bat" %*
exit /b %errorlevel%
