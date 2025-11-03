@echo off
title REMOVA O PENDRIVE
echo.
echo =================================================================
echo.
echo    POR FAVOR, REMOVA O PENDRIVE AGORA E PRESSIONE QUALQUER TECLA
echo.
echo =================================================================
echo.
pause > nul

:: Remove a chave RunOnce para que este script nao seja executado novamente
:: O comando 'reg delete' é usado para remover a chave que executa este script.
:: A chave é HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\RunOnce\ManageAppPreBoot
reg delete "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\RunOnce" /v ManageAppPreBoot /f

:: Remove o proprio script
:: O '%~f0' é uma variável especial que representa o caminho completo do script atual.
del "%~f0"

:: Continua a inicializacao do Windows
exit
