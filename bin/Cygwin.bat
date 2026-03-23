@echo off

set TCLLIBPATH=%~dp0..\lib

chdir /d C:\cygwin\bin
start /MAX mintty -c "%~dp0.minttyrc" -i /Cygwin-Terminal.ico -e /bin/bash --login -c "exec bash --rcfile '%~dp0.bashrc' -i"
