# Export semua workflow dari container n8n ke folder ./workflows
$ErrorActionPreference = "Stop"

$workflowDir = "workflows"
$backupDir = "/home/node/.n8n/backups"

if (-not (Test-Path $workflowDir)) {
    New-Item -ItemType Directory -Path $workflowDir | Out-Null
}

Write-Host "Exporting workflows from n8n container..."
docker exec n8n n8n export:workflow --all --output=$backupDir

Write-Host "Copying to local ./$workflowDir ..."
docker cp "n8n:$backupDir/." "./$workflowDir"

Write-Host "Done. Files saved in ./$workflowDir"
Write-Host "Next: git add workflows && git commit -m 'update workflows' && git push"