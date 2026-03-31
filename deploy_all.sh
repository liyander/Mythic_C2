#!/bin/bash

if [[ "$1" == "--revert" || "$1" == "-r" ]]; then
    echo -e "\e[36m[*] Reverting Mythic C2 Lab...\e[0m"
    
    # Try both docker-compose and docker compose
    docker-compose down -v 2>/dev/null || docker compose down -v
    
    if [ -d "Mythic" ]; then
        echo -e "\e[36m[*] Stopping Mythic C2 Server...\e[0m"
        cd Mythic
        ./mythic-cli stop
        cd ..
    fi
    echo -e "\e[32m[+] Lab successfully reverted!\e[0m"
    exit 0
fi

echo -e "\e[36m[*] Deploying Mythic C2 Lab (Server + Agents) on Linux...\e[0m"

# 1. Clone Mythic C2 Repository
if [ ! -d "Mythic" ]; then
    echo -e "\e[36m[*] Cloning Mythic repository...\e[0m"
    git clone https://github.com/its-a-feature/Mythic.git
else
    echo -e "\e[36m[*] Mythic repository already exists. Skipping clone.\e[0m"
fi

# 2. Start Mythic Server natively 
echo -e "\e[36m[*] Starting Mythic Server...\e[0m"
cd Mythic
make
cd ..

# 3. Build and Start Victim Containers
echo -e "\e[36m[*] Building and Starting Agent/Victim Containers...\e[0m"
docker-compose up -d --build 2>/dev/null || docker compose up -d --build

echo -e "\e[32m[+] Lab deployment complete!\e[0m"
echo -e "\e[32m[+] Access Mythic C2 via https://<YOUR_SERVER_IP>:7443\e[0m"
echo -e "\e[33m[+] To revert the lab, run: ./deploy_all.sh --revert\e[0m"
