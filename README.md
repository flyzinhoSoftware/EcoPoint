# EcoPoint - Guia de Inicialização

Este documento descreve os comandos usados para configurar e iniciar o servidor de desenvolvimento do projeto EcoPoint (Laravel).

## Pré-requisitos
- PHP instalado (com XAMPP ou similar)
- Composer instalado
- Node.js e npm instalados

## Passos para Inicialização

### 1. Instalar Dependências do Composer
```bash
composer install
```

### 2. Configurar Arquivo de Ambiente
Copie o arquivo de exemplo e configure as variáveis de ambiente:
```bash
copy .env.example .env
```

### 3. Gerar Chave da Aplicação
```bash
php artisan key:generate
```

### 4. Criar Banco de Dados SQLite
```bash
New-Item -ItemType File -Path database\database.sqlite -Force
```
Ou no PowerShell:
```powershell
New-Item -ItemType File -Path database\database.sqlite -Force
```

### 5. Executar Migrações
```bash
php artisan migrate
```

### 6. Iniciar Servidor Laravel
```bash
php artisan serve
```

### 7. Iniciar Servidor de Desenvolvimento (Vite)
```bash
npm run dev
```

## Inicialização Automática
Para facilitar, foi criado o arquivo `setup_and_start.bat` que executa todos os passos automaticamente:
```bash
setup_and_start.bat
```

## Acesso à Aplicação
Após iniciar os servidores:
- Aplicação: http://localhost:8000
- Vite (desenvolvimento): http://localhost:5174

## Notas
- No Windows, a extensão `pcntl` não está disponível, então `composer run dev` falha. Use os comandos separados.
- O banco de dados é SQLite para simplicidade.
- Os servidores rodam em background.

In order to ensure that the Laravel community is welcoming to all, please review and abide by the [Code of Conduct](https://laravel.com/docs/contributions#code-of-conduct).

## Security Vulnerabilities

If you discover a security vulnerability within Laravel, please send an e-mail to Taylor Otwell via [taylor@laravel.com](mailto:taylor@laravel.com). All security vulnerabilities will be promptly addressed.

## License

The Laravel framework is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
