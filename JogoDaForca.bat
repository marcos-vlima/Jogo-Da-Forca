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


:: ===========================================
:: medir a palavra escolhida

set "tamanhoPalavra=0"

for /l %%i in (0,1,10000) do (
    if "!palavraEscolhida:~%%i,1!"=="" (
        set "tamanhoPalavra=%%i"
        goto :fimMedir
    ) 
)

:fimMedir
echo Tamanho da palavra: !tamanhoPalavra!

pause 
exit /b 0



