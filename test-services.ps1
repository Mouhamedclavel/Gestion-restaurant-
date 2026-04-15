# Script de test des microservices restaurant, order et delivery
# Exécutez d'abord : docker compose up --build

Write-Host "Vérification du service restaurant..."
try {
    $restaurants = Invoke-RestMethod -Uri http://localhost:8081/api/restaurants -Method Get
    Write-Host "Restaurants reçus :"
    $restaurants | ConvertTo-Json -Depth 4
} catch {
    Write-Host "Erreur lors de l'appel à restaurant-service : $_"
}

Write-Host "`nCréation d'une commande sur order-service..."
$body = @{
    restaurantId = 1
    customerName = 'Ali'
    items = @(
        @{ menuItemId = 1; quantity = 2 }
    )
} | ConvertTo-Json

try {
    $order = Invoke-RestMethod -Uri http://localhost:8082/api/orders -Method Post -ContentType 'application/json' -Body $body
    Write-Host "Commande créée :"
    $order | ConvertTo-Json -Depth 6
} catch {
    Write-Host "Erreur lors de la création de commande : $_"
}

Write-Host "`nVérification des livraisons sur delivery-service..."
try {
    $deliveries = Invoke-RestMethod -Uri http://localhost:8083/api/deliveries -Method Get
    Write-Host "Livraisons reçues :"
    $deliveries | ConvertTo-Json -Depth 6
} catch {
    Write-Host "Erreur lors de l'appel à delivery-service : $_"
}

Write-Host "`nTerminé. Si la commande a bien été créée, la livraison doit apparaître après consommation de l'événement RabbitMQ."