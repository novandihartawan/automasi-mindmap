# Import semua workflow dari folder ./workflows ke container n8n
$ErrorActionPreference = "Stop"

$workflowDir = "workflows"
$importDir = "/home/node/.n8n/import"

if (-not (Test-Path $workflowDir)) {
    Write-Error "Folder ./$workflowDir tidak ditemukan."
}

Write-Host "Copying to container..."
docker cp "./$workflowDir" "n8n:$importDir"

Write-Host "Importing workflows into n8n..."
docker exec n8n n8n import:workflow --input=$importDir

Write-Host "Done."