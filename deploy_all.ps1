# deploy_all.ps1
param (
    [switch]$Revert = $false
)

if ($Revert) {
    Write-Host "[*] Reverting Mythic C2 Lab..." -ForegroundColor Cyan
    docker-compose down -v
    
    if (Test-Path -Path "Mythic") {
        Write-Host "[*] Stopping Mythic C2 Server..."
        cd Mythic
        wsl -d Ubuntu -e bash -c "cd `$(Convert-Path .) && ./mythic-cli stop" 
        cd ..
    }
    Write-Host "[+] Lab successfully reverted!" -ForegroundColor Green
    exit
}

Write-Host "[*] Deploying Mythic C2 Lab (Server + Agents)..." -ForegroundColor Cyan

# 1. Clone Mythic C2 Repository
if (!(Test-Path -Path "Mythic")) {
    Write-Host "[*] Cloning Mythic repository..."
    git clone https://github.com/its-a-feature/Mythic.git
} else {
    Write-Host "[*] Mythic repository already exists. Skipping clone."
}

# 2. Start Mythic Server via WSL (Required on Windows)
Write-Host "[*] Starting Mythic Server..."
cd Mythic
Write-Host "[!] Executing Mythic make command inside WSL..."
wsl -d Ubuntu -e bash -c "cd `$(Convert-Path .) && make"
cd ..

# 3. Build and Start Victim Containers
Write-Host "[*] Building and Starting Agent/Victim Containers..."
docker-compose up -d --build

Write-Host "[+] Lab deployment complete!" -ForegroundColor Green
Write-Host "[+] Access Mythic C2 via https://localhost:7443"
Write-Host "[+] To revert the lab, run: .\deploy_all.ps1 -Revert" -ForegroundColor Yellow