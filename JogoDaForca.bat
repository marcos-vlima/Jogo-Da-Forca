@echo off
chcp 65001 > nul
setlocal enabledelayedexpansion

title Jogo da Forca

:: ===========================================
:: Verificar se o arquivo palavras.txt existe

set "arquivo=%~dp0palavras.txt"

if not exist "%arquivo%" (
    echo O arquivo palavras.txt nao foi encontrado.
    pause
    exit /b 1
)

:: ===========================================
:: Função para escolher uma palavra aleatória do arquivo palavras.txt

echo Bem-vindo ao Jogo da Forca!

pause 
exit /b 0



