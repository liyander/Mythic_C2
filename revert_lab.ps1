# revert_lab.ps1
Write-Host "[*] Reverting Mythic C2 Lab..." -ForegroundColor Cyan

# 1. Stop and remove Victim Containers
Write-Host "[*] Stopping Victim Containers..."
docker-compose down

# 2. Stop Mythic C2
if (Test-Path -Path "Mythic") {
    Write-Host "[*] Stopping Mythic C2 Server..."
    cd Mythic
    wsl -d Ubuntu -e bash -c "cd $(Convert-Path .) && ./mythic-cli stop" 
    cd ..
}

# 3. (Optional) Remove Mythic Repository
$choice = Read-Host "Do you want to delete the Mythic C2 repository and all its data? (Y/N)"
if ($choice -eq 'Y' -or $choice -eq 'y') {
    Write-Host "[*] Deleting Mythic repository..."
    Remove-Item -Path "Mythic" -Recurse -Force
    Write-Host "[+] Repository deleted."
}

Write-Host "[+] Lab successfully reverted!" -ForegroundColor Green