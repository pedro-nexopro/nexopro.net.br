@echo off
echo ========================================
echo   Nexo Pro - Publicar Site no GitHub
echo ========================================
echo.

cd /d "%~dp0"

git add -A

git commit -m "Atualizacao do site Nexo Pro"

set /p TOKEN="Cole seu GitHub Token aqui e pressione Enter: "

git remote remove origin 2>nul
git remote add origin https://pedro-nexopro:%TOKEN%@github.com/pedro-nexopro/nexopro.net.br.git
git push --force origin main

echo.
echo ========================================
echo   Pronto! Site publicado no GitHub.
echo ========================================
pause
