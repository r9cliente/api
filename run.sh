#!/bin/bash

# --- Configuração e Build do Frontend ---
echo "Construindo o Frontend..."
cd frontend
npm install
npm run build

if [ $? -ne 0 ]; then
    echo "Erro ao construir o Frontend. Verifique os logs." >&2
    exit 1
fi
cd ..

# --- Configuração do Backend ---
echo "Configurando o Backend..."
cd backend
pip install -r requirements.txt

if [ $? -ne 0 ]; then
    echo "Erro ao instalar dependências do Backend. Verifique os logs." >&2
    exit 1
fi

# Inicializar o banco de dados (se não existir)
python -c "from main import app, db; with app.app_context(): db.create_all()"

# --- Iniciar Backend e Frontend ---
# O Replit expõe a porta 80 para o serviço web principal.
# Vamos rodar o Gunicorn (servidor WSGI para Flask) na porta 5000
# e o Replit fará o proxy para a porta 80.

echo "Iniciando o Backend com Gunicorn na porta 5000..."
gunicorn --bind 0.0.0.0:5000 main:app &

# Aguardar um pouco para o backend iniciar
sleep 5

echo "Aplicação pronta! O Replit deve expor a porta 5000 automaticamente."

