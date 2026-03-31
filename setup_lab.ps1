# setup_lab.ps1
Write-Host "[*] Setting up Mythic C2 Lab..." -ForegroundColor Cyan

# 1. Clone Mythic C2 Repository
if (!(Test-Path -Path "Mythic")) {
    Write-Host "[*] Cloning Mythic repository..."
    git clone https://github.com/its-a-feature/Mythic.git
} else {
    Write-Host "[*] Mythic repository already exists. Skipping clone."
}

# 2. Start Mythic
Write-Host "[*] Starting Mythic Server..."
cd Mythic
# On Windows, using make might require WSL or equivalent. We can use the Mythic CLI.
# Ensure dependencies are installed or use WSL.
Write-Host "[!] Note: Mythic C2 is best run within WSL2 (Ubuntu) on Windows."
wsl -d Ubuntu -e bash -c "cd $(Convert-Path .) && make" || Write-Host "[!] Make command failed. You may need to run 'make' inside WSL2 manually." -ForegroundColor Red
cd ..

# 3. Start Victim Containers
Write-Host "[*] Starting Victim Containers (Ubuntu)..."
docker-compose up -d

Write-Host "[+] Lab setup complete!" -ForegroundColor Green
Write-Host "[+] Access Mythic C2 via https://localhost:7443"
Write-Host "[+] Default credentials: mythic_admin / mythic_password (check Mythic/.env to confirm)"