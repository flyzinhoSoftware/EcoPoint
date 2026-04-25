@echo off
echo Verificando e configurando o ambiente...

if not exist .env (
    echo Copiando .env.example para .env...
    copy .env.example .env
)

echo Gerando chave da aplicacao...
php artisan key:generate

if not exist database\database.sqlite (
    echo Criando banco de dados SQLite...
    echo. > database\database.sqlite
)

echo Executando migracoes...
php artisan migrate

echo Iniciando servidores...
start "" php artisan serve
start "" npm run dev

echo Servidores iniciados automaticamente. Pressione qualquer tecla para sair.
pause >nul