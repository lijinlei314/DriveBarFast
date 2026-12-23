@echo off
cd /d "%~dp0"
"%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /nologo /codepage:65001 /r:System.Web.Extensions.dll /target:winexe /optimize+ /out:DriveBarFast.exe DriveBarFast.cs
exit /b %errorlevel%
