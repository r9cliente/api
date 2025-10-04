# Projeto SaaS de Atendentes Virtuais para WhatsApp

Este projeto consiste em uma aplicação SaaS para gerenciamento de atendentes virtuais de WhatsApp, com um backend em Python (Flask) e um frontend em JavaScript (React).

## Estrutura do Projeto

O projeto está organizado em dois diretórios principais:

-   `backend/`: Contém o código Python (Flask) para a API e lógica de negócio.
-   `frontend/`: Contém o código JavaScript (React/Vite) para a interface do usuário.

## Deploy no Replit

O Replit é uma plataforma excelente para hospedar este tipo de aplicação, pois suporta tanto Python quanto Node.js e oferece um ambiente de desenvolvimento e deploy integrado. Siga os passos abaixo para fazer o deploy do seu projeto no Replit.

### 1. Importar o Projeto para o Replit

1.  **Crie um novo Repl:** Vá para [replit.com](https://replit.com/) e faça login. Clique em `+ Create Repl`.
2.  **Importar do GitHub (Recomendado):** Se o seu projeto estiver em um repositório GitHub, selecione `Import from GitHub` e cole a URL do seu repositório. O Replit clonará o projeto automaticamente.
3.  **Importar via ZIP:** Se você tiver o projeto em um arquivo ZIP, crie um Repl vazio (pode ser Python ou Node.js) e faça o upload do arquivo ZIP. Descompacte-o e organize os arquivos conforme a estrutura `backend/` e `frontend/`.

### 2. Configuração do Replit

O projeto já inclui um arquivo `.replit` e um script `run.sh` que configuram o ambiente e iniciam a aplicação automaticamente. No entanto, você precisará configurar as variáveis de ambiente.

#### Variáveis de Ambiente

1.  No Replit, clique no ícone de cadeado (`Secrets`) na barra lateral esquerda.
2.  Adicione uma nova variável de ambiente:
    *   **Key:** `SECRET_KEY`
    *   **Value:** `sua_chave_secreta_aqui` (substitua por uma chave forte e única)

    Esta chave é usada pelo Flask para segurança da sessão. Você pode encontrar um exemplo no arquivo `backend/.env.example`.

### 3. Executando a Aplicação

Com o arquivo `.replit` e `run.sh` configurados, o Replit deve detectar automaticamente como iniciar sua aplicação.

1.  Clique no botão `Run` no Replit.
2.  O script `run.sh` será executado, que fará o seguinte:
    *   Navegar para o diretório `frontend/`, instalar as dependências Node.js e construir o frontend (gerando a pasta `frontend/dist`).
    *   Navegar para o diretório `backend/`, instalar as dependências Python e iniciar o backend Flask usando Gunicorn na porta `5000`.

### 4. Acessando a Aplicação

Após a execução bem-sucedida, o Replit irá expor sua aplicação em uma URL pública. Você verá a URL na janela de visualização do Replit. O frontend será servido pelo backend Flask.

### Observações Importantes

*   **Banco de Dados SQLite:** O Replit pode ter um sistema de arquivos efêmero. Para produção, considere usar um banco de dados persistente externo (como PostgreSQL, que o Replit suporta integração) em vez de SQLite, para evitar perda de dados a cada reinício do contêiner.
*   **CORS:** As configurações de CORS no `backend/main.py` permitem requisições de `http://localhost:5173`, `http://127.0.0.1:5173`, `http://localhost:5174`, `http://127.0.0.1:5174`. Para o deploy no Replit, o frontend será servido pelo próprio backend, então essas configurações de `origins` podem ser ajustadas ou removidas se não houver um frontend separado em outra URL.
*   **Scripts do Frontend:** O `package.json` do frontend foi configurado para usar `vite`. Se o seu projeto React original usava outra ferramenta (como `create-react-app`), você pode precisar ajustar os scripts `dev` e `build` no `frontend/package.json` para corresponder à sua configuração original.

Com esta configuração, sua aplicação estará online e persistente no Replit.
