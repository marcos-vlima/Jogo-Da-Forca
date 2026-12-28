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
:: Função para carregar palavras do arquivo para um array
set totalDePalavras=0
for /f "usebackq delims=" %%p in ("%arquivo%") do (
    set /a totalDePalavras+=1
    set "palavra[!totalDePalavras!]=%%p"
)

:: ===========================================
:: Sorteia uma palavra aleatória
set /a palavraAleatoria=!random! %% totalDePalavras + 1
set "palavraEscolhida=!palavra[%palavraAleatoria%]!"
echo Palavra escolhida: !palavraEscolhida!

pause 
exit /b 0



