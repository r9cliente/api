#!/bin/bash

echo "Iniciando a configuração do ambiente..."

# --- Configuração do Backend (Python) ---
echo "\nConfigurando o ambiente Python..."

# Verificar se o Python está instalado
if ! command -v python3 &> /dev/null
then
    echo "Python3 não encontrado. Por favor, instale o Python3 para continuar."
    exit 1
fi

# Verificar se o pip está instalado
if ! command -v pip3 &> /dev/null
then
    echo "pip3 não encontrado. Instalando pip3..."
    sudo apt-get update
    sudo apt-get install -y python3-pip
fi

echo "Instalando dependências Python..."
pip3 install -r requirements.txt

# --- Configuração do Frontend (Node.js/NPM) ---
echo "\nConfigurando o ambiente Node.js..."

# Verificar se o Node.js está instalado
if ! command -v node &> /dev/null
then
    echo "Node.js não encontrado. Por favor, instale o Node.js (versão LTS recomendada) para continuar."
    echo "Você pode baixá-lo em: https://nodejs.org/en/download/"
    exit 1
fi

# Verificar se o npm está instalado
if ! command -v npm &> /dev/null
then
    echo "npm não encontrado. Por favor, instale o npm (geralmente vem com o Node.js) para continuar."
    exit 1
fi

echo "Instalando dependências Node.js..."
npm install

echo "\nConfiguração concluída!"
echo "Agora você pode iniciar o backend e o frontend separadamente."

