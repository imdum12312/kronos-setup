#!/bin/bash

exec_with_bar() {
    "$@" > /dev/null 2>&1 &
    PID=$!
    echo -n "["
    while kill -0 $PID 2>/dev/null; do
        echo -n "█"
        sleep 0.5
    done
    echo "]"
}

echo "
██╗  ██╗██████╗  ██████╗ ███╗   ██╗ ██████╗ ███████╗
██║ ██╔╝██╔══██╗██╔═══██╗████╗  ██║██╔═══██╗██╔════╝
█████╔╝ ██████╔╝██║   ██║██╔██╗ ██║██║   ██║███████╗
██╔═██╗ ██╔══██╗██║   ██║██║╚██╗██║██║   ██║╚════██║
██║  ██╗██║  ██║╚██████╔╝██║ ╚████║╚██████╔╝███████║
╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═══╝ ╚═════╝ ╚══════╝

──────────────────────────────────────────────────────
                                                    "

OS=$(uname -s)

if [[ "$OS" == "Linux" ]]; then
    sudo -v
fi

echo -n "Cloning Kronos repo    "
exec_with_bar git clone https://github.com/imdum12312/Kronos-V1
cd Kronos-V1 || exit

if ! command -v node &> /dev/null; then
    echo "Node.js not found. Installing    "

    if [[ "$OS" == "Linux" ]]; then
        sudo apt update -qq > /dev/null 2>&1
        echo -n "Installing Node & NPM    "
        exec_with_bar sudo apt install -y nodejs npm
    elif [[ "$OS" == "Darwin" ]]; then
        echo -n "Installing Node    "
        exec_with_bar brew install node
    elif [[ "$OS" == "MINGW"* || "$OS" == "CYGWIN"* ]]; then
        echo "Windows detected."
        curl -# -L -o node-installer.msi https://nodejs.org/dist/v20.11.1/node-v20.11.1-x64.msi
        
        echo -n "Running installer    "
        exec_with_bar msiexec //i node-installer.msi //qn
    else
        echo "OS not supported."
        exit 1
    fi
else
    echo "Node.js found!"
fi
echo -n "Installing dependencies    "
exec_with_bar npm install


echo "Running Kronos"
node index.js  
