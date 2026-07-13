$port = 8000
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$port/")

Write-Output "Starting HTTP Server on http://localhost:$port/ ..."
try {
    $listener.Start()
    Write-Output "Server successfully started. Press Ctrl+C in terminal or kill the task to stop."
    
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response

        $url = $request.Url.LocalPath
        Write-Output "$($request.HttpMethod) $($request.Url.PathAndQuery)"

        # Map URL to local path in CAVO folder
        if ($url -eq "/") {
            $url = "/index.html"
        }
        
        # Remove any leading directory traversal or normalize paths
        $cleanUrl = $url.Replace("../", "").Replace("..\", "")
        $localPath = Join-Path "c:\Users\Admin\Desktop\CAVO" $cleanUrl.TrimStart('/')

        # Check if file exists
        if (Test-Path $localPath -PathType Leaf) {
            $extension = [System.IO.Path]::GetExtension($localPath).ToLower()
            $contentType = switch ($extension) {
                ".html" { "text/html; charset=utf-8" }
                ".css"  { "text/css" }
                ".js"   { "application/javascript" }
                ".png"  { "image/png" }
                ".jpg"  { "image/jpeg" }
                ".jpeg" { "image/jpeg" }
                ".gif"  { "image/gif" }
                ".svg"  { "image/svg+xml" }
                default { "application/octet-stream" }
            }

            $response.ContentType = $contentType
            try {
                $bytes = [System.IO.File]::ReadAllBytes($localPath)
                $response.ContentLength64 = $bytes.Length
                $response.OutputStream.Write($bytes, 0, $bytes.Length)
            } catch {
                $response.StatusCode = 500
                $errorMessage = "500 Internal Server Error: $_"
                $bytes = [System.Text.Encoding]::UTF8.GetBytes($errorMessage)
                $response.ContentLength64 = $bytes.Length
                $response.OutputStream.Write($bytes, 0, $bytes.Length)
            }
        } else {
            $response.StatusCode = 404
            $errorMessage = "404 Not Found: The requested file '$cleanUrl' does not exist."
            $bytes = [System.Text.Encoding]::UTF8.GetBytes($errorMessage)
            $response.ContentType = "text/plain; charset=utf-8"
            $response.ContentLength64 = $bytes.Length
            $response.OutputStream.Write($bytes, 0, $bytes.Length)
        }
        $response.Close()
    }
} catch {
    Write-Output "Error starting/running server: $_"
} finally {
    if ($listener.IsListening) {
        $listener.Stop()
    }
    Write-Output "Server stopped."
}
