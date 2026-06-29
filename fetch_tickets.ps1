# Create report folder if it doesn't exist
New-Item -ItemType Directory -Force -Path "report" | Out-Null

$headers = @{
    "Authorization" = "Basic N0VCSDE3dHQyQnNWNWxNdWQ6MTIzNDU2"
    "User-Agent" = "insomnia/2023.5.8"
}

135215..135220 | ForEach-Object {
    $ticketId = $_
    $url = "https://homelanehelpdesk.freshservice.com/api/v2/tickets/$ticketId/conversations"
    $outputFile = "report\ticket_${ticketId}.json"
    
    Write-Host "Fetching conversations for Ticket ID: $ticketId..."
    
    try {
        # Using curl.exe if available for direct raw JSON output, otherwise fallback to Invoke-RestMethod
        if (Get-Command curl.exe -ErrorAction SilentlyContinue) {
            curl.exe -s --request GET --url $url --header "Authorization: Basic N0VCSDE3dHQyQnNWNWxNdWQ6MTIzNDU2" --header "User-Agent: insomnia/2023.5.8" -o $outputFile
        } else {
            $response = Invoke-RestMethod -Uri $url -Headers $headers -Method Get
            $response | ConvertTo-Json -Depth 100 | Out-File -FilePath $outputFile -Encoding utf8
        }
        Write-Host "Successfully saved -> $outputFile" -ForegroundColor Green
    } catch {
        Write-Host "Error fetching Ticket ID ${ticketId}: $_" -ForegroundColor Red
    }
}

Write-Host "`nAll completed! Files are saved in the 'report' directory." -ForegroundColor Cyan
