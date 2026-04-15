# Script PowerShell pour arrêter les microservices Docker
# Exécutez ce script depuis le dossier du projet Restaurant.

Write-Host "Arrêt des services Docker..."

try {
    docker compose down
    Write-Host "Services arrêtés avec succès."
} catch {
    Write-Host "Erreur lors de l'arrêt de Docker Compose : $_"
}
