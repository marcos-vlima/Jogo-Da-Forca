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

:: ===========================================
:: Inicializar variáveis do jogo

set "alfabeto=ABCDEFGHIJKLMNOPQRSTUVWXYZ"
set /a erros=0
set /a letrasCertas=0

:jogo
cls

call :desenharForca
call :escreverLetras

if %erros% geq 6 (
    echo Voce perdeu! A palavra era: !palavraEscolhida!
    goto :final
)

if %letrasCertas% geq %tamanhoPalavra% (
    echo Parabens! Voce ganhou! A palavra era: !palavraEscolhida!
    goto :final
)

choice /c %alfabeto% /n /m "Escolha uma letra: " > nul
:: '/c' define as opções válidas (A-Z)
:: '/n' oculta a lista de opções
:: '/m' exibe a mensagem solicitando a escolha da letra

set /a indice=%errorlevel%-1
set "letraEscolhida=!alfabeto:~%indice%,1!"

if defined letraUsada[%letraEscolhida%] (
    echo Voce ja escolheu a letra %letraEscolhida%. Tente novamente.
    timeout /t 1 > nul
    goto jogo
)

set "letraUsada[%letraEscolhida%]=1"
set "letrasTentadas=!letrasTentadas! %letraEscolhida%"

if "!palavraEscolhida!"=="!palavraEscolhida:%letraEscolhida%=!" (
    set /a erros+=1
    echo A letra %letraEscolhida% nao esta na palavra.
) else (
    echo A letra %letraEscolhida% esta na palavra!
    set /a letrasCertas +=1
)

goto jogo


:: ===========================================
:: Desenhar a forca 

:desenharForca
:escreverForca

set "cabeca= "
set "tronco= "
set "bracoEsquerdo= "
set "bracoDireito= "
set "pernaEsquerda= "
set "pernaDireita= "

:: contagem de erros
if %erros% geq 1 set "cabeca=O"
if %erros% geq 2 set "tronco=|"
if %erros% geq 3 set "bracoEsquerdo=/"
if %erros% geq 4 set "bracoDireito=\"
if %erros% geq 5 set "pernaEsquerda=/"
if %erros% geq 6 set "pernaDireita=\"

echo     +---+
echo     ^|   ^|
echo     ^|   !cabeca!
echo     ^|  !bracoEsquerdo!!tronco!!bracoDireito!
echo     ^|  !pernaEsquerda! !pernaDireita!
echo     ^|
echo   =========

goto :eof




:: ===========================================
:: Escrever letras escolhidas

:escreverLetras
set "palavraExibida="
set /a ultimoIndice=tamanhoPalavra-1
for /l %%i in (0,1,!ultimoIndice!) do (
    set "letra=!palavraEscolhida:~%%i,1!"
    for %%l in (!letra!) do (
        if defined letraUsada[%%l] (
            set "palavraExibida=!palavraExibida!!letra! "
            ) else (
                set "palavraExibida=!palavraExibida!_ "
            )
        )
    )
)

echo Palavra: !palavraExibida!
goto :eof



:: ===========================================
:: Final
:final
pause
exit /b 0



