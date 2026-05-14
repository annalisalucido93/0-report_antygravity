param (
    [Parameter(Mandatory=$true)]
    [string]$Message
)

Write-Host "--- Inizio sincronizzazione Git ---" -ForegroundColor Cyan

# Aggiunge tutti i file
Write-Host "Aggiunta file..."
git add .

# Esegue il commit
Write-Host "Esecuzione commit con messaggio: $Message"
git commit -m "$Message"

if ($LASTEXITCODE -ne 0) {
    Write-Host "Errore durante il commit. Forse non ci sono modifiche?" -ForegroundColor Yellow
} else {
    # Esegue il push
    Write-Host "Invio modifiche al server (push)..."
    git push origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Sincronizzazione completata con successo!" -ForegroundColor Green
    } else {
        Write-Host "Errore durante il push!" -ForegroundColor Red
    }
}

Write-Host "--- Fine ---"
