#!/bin/bash

echo "Iniciando o projeto completo..."

# Verificar e executar o setup.sh se necessário
if [ ! -f ".setup_done" ]; then
    echo "Executando a configuração inicial (setup.sh)..."
    chmod +x setup.sh
    ./setup.sh
    if [ $? -ne 0 ]; then
        echo "Erro na configuração inicial. Abortando."
        exit 1
    fi
    touch .setup_done
fi

# Iniciar o Backend (Python Flask) em segundo plano
echo "Iniciando o Backend (Python Flask) em segundo plano..."
python3 main.py > backend.log 2>&1 & 
BACKEND_PID=$!
echo "Backend iniciado com PID: $BACKEND_PID. Log em backend.log"

# Iniciar o Frontend (Node.js/React) em segundo plano
echo "Iniciando o Frontend (Node.js/React) em segundo plano..."
# O comando correto para iniciar o frontend pode variar. 
# Assumindo que o frontend é um projeto React/Vite, 'npm run dev' é comum.
# Se não funcionar, verifique o package.json para o script de inicialização do frontend.
npm run dev > frontend.log 2>&1 & 
FRONTEND_PID=$!
echo "Frontend iniciado com PID: $FRONTEND_PID. Log em frontend.log"

echo "\nProjeto iniciado com sucesso!"
echo "Backend rodando em http://localhost:5000"
echo "Frontend rodando em http://localhost:5173 (ou porta similar)"
echo "Para parar o projeto, execute: ./stop.sh"

# Salvar PIDs para o script de parada
echo $BACKEND_PID > .pids
echo $FRONTEND_PID >> .pids

