# Script PowerShell pour démarrer les microservices avec Docker Compose
# Exécutez ce script depuis le dossier du projet Restaurant.

Write-Host "Démarrage des services Docker..."

try {
    docker compose up --build
} catch {
    Write-Host "Erreur lors de l'exécution de Docker Compose : $_"
}
