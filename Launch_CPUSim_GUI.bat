@echo off
title ICU Patient Triage Processor - CPU Sim 4.0.11 GUI Launcher
set CPUSIM_DIR=E:\CPUSim4.0.11\CPUSim4.0.11
set PROJ_DIR=%~dp0

if not exist "%CPUSIM_DIR%\CPUSim-4.0.11.jar" (
    echo [ERROR] Could not find CPUSim-4.0.11.jar at "%CPUSIM_DIR%".
    echo Edit CPUSIM_DIR inside Launch_CPUSim_GUI.bat if you moved CPU Sim.
    pause
    exit /b 1
)

echo Launching CPU Sim 4.0.11 with ICU_Triage_Processor.cpu and main_nested_triage_demo.a ...
pushd "%CPUSIM_DIR%"
java -cp ".;CPUSim-4.0.11.jar;richtextfx-0.6.10.jar;reactfx-2.0-M4.jar;flowless-0.4.5.jar;guava-19.0.jar;undofx-1.2.jar;wellbehavedfx-0.1.1.jar" cpusim.Main -m "%PROJ_DIR%ICU_Triage_Processor.cpu" -t "%PROJ_DIR%main_nested_triage_demo.a"
popd
