$port = 8080
$folder = "C:\Users\ABHISHEK\memory-game-GHCP-main"

Write-Host "Starting Memory Game Server..." -ForegroundColor Green
Write-Host "Folder: $folder" -ForegroundColor Cyan
Write-Host "Port: $port" -ForegroundColor Cyan

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$port/")
$listener.Start()

Write-Host ""
Write-Host "================================" -ForegroundColor Green
Write-Host "Server is running!" -ForegroundColor Green
Write-Host "Open browser and go to:" -ForegroundColor Yellow
Write-Host "http://localhost:$port/memory-game.html" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Green
Write-Host ""
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response
        $requestPath = $request.RawUrl
        
        if ($requestPath -eq "/") {
            $requestPath = "/memory-game.html"
        }
        
        $filePath = Join-Path $folder ($requestPath.TrimStart('/'))
        
        if (Test-Path $filePath -PathType Leaf) {
            $bytes = [System.IO.File]::ReadAllBytes($filePath)
            $response.ContentLength64 = $bytes.Length
            $response.ContentType = "text/html; charset=utf-8"
            $response.OutputStream.Write($bytes, 0, $bytes.Length)
            Write-Host "GET $requestPath - 200 OK" -ForegroundColor Green
        } else {
            $response.StatusCode = 404
            $notFoundMsg = "404 - File Not Found"
            $notFoundBytes = [System.Text.Encoding]::UTF8.GetBytes($notFoundMsg)
            $response.OutputStream.Write($notFoundBytes, 0, $notFoundBytes.Length)
            Write-Host "GET $requestPath - 404 Not Found" -ForegroundColor Red
        }
        
        $response.Close()
    }
}
catch {
    Write-Host "Error: $_" -ForegroundColor Red
}
finally {
    $listener.Stop()
    $listener.Close()
    Write-Host ""
    Write-Host "Server stopped." -ForegroundColor Yellow
}
