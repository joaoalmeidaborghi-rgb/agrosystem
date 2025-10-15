@echo off
echo Iniciando Sistema Gerencial Agro...
echo Servidor rodando em http://localhost:8080
echo Pressione Ctrl+C para parar o servidor
echo.

cd /d "%~dp0public"
start http://localhost:8080

powershell -ExecutionPolicy Bypass -Command ^
"$listener = New-Object System.Net.HttpListener; ^
$listener.Prefixes.Add('http://localhost:8080/'); ^
$listener.Start(); ^
Write-Host 'Servidor HTTP iniciado em http://localhost:8080'; ^
Write-Host 'Pressione Ctrl+C para parar...'; ^
try { ^
    while ($listener.IsListening) { ^
        $context = $listener.GetContext(); ^
        $request = $context.Request; ^
        $response = $context.Response; ^
        $localPath = $request.Url.LocalPath; ^
        if ($localPath -eq '/') { $localPath = '/index.html' }; ^
        $filePath = Join-Path (Get-Location) $localPath.TrimStart('/'); ^
        if (Test-Path $filePath) { ^
            $ext = [System.IO.Path]::GetExtension($filePath).ToLower(); ^
            switch ($ext) { ^
                '.html' { $response.ContentType = 'text/html; charset=utf-8' } ^
                '.css' { $response.ContentType = 'text/css' } ^
                '.js' { $response.ContentType = 'application/javascript' } ^
                '.json' { $response.ContentType = 'application/json' } ^
                default { $response.ContentType = 'text/plain' } ^
            }; ^
            $content = [System.IO.File]::ReadAllBytes($filePath); ^
            $response.ContentLength64 = $content.Length; ^
            $response.OutputStream.Write($content, 0, $content.Length); ^
        } else { ^
            $response.StatusCode = 404; ^
            $notFound = [System.Text.Encoding]::UTF8.GetBytes('404 - Arquivo nao encontrado'); ^
            $response.ContentLength64 = $notFound.Length; ^
            $response.OutputStream.Write($notFound, 0, $notFound.Length); ^
        }; ^
        $response.OutputStream.Close(); ^
    } ^
} catch { ^
    Write-Host 'Servidor parado.' ^
} finally { ^
    $listener.Stop(); ^
}"

pause