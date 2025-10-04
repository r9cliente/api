#!/bin/bash

echo "Parando o projeto..."

if [ -f ".pids" ]; then
    BACKEND_PID=$(head -n 1 .pids)
    FRONTEND_PID=$(tail -n 1 .pids)

    if [ -n "$BACKEND_PID" ]; then
        echo "Parando o Backend (PID: $BACKEND_PID)..."
        kill $BACKEND_PID
    fi

    if [ -n "$FRONTEND_PID" ]; then
        echo "Parando o Frontend (PID: $FRONTEND_PID)..."
        kill $FRONTEND_PID
    fi

    rm .pids
    rm .setup_done
    echo "Projeto parado e arquivos temporários removidos."
else
    echo "Nenhum processo em execução encontrado (arquivo .pids não existe)."
    echo "Se os processos ainda estiverem rodando, você pode precisar pará-los manualmente."
fi

