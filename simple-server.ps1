Add-Type -AssemblyName System.Web

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add('http://localhost:3000/')
$listener.Start()

Write-Host "Servidor HTTP iniciado em http://localhost:3000"
Write-Host "Pressione Ctrl+C para parar o servidor"

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response
        
        $localPath = $request.Url.LocalPath
        Write-Host "Requisição: $localPath"
        
        # Handle API routes
        if ($localPath.StartsWith('/api/')) {
            $response.ContentType = 'application/json'
            
            if ($localPath -eq '/api/dashboard') {
                $dashboardData = @{
                    total = 15
                    pendentes = 8
                    em_andamento = 4
                    concluidos = 2
                    cancelados = 1
                    atrasados = 3
                } | ConvertTo-Json
                
                $content = [System.Text.Encoding]::UTF8.GetBytes($dashboardData)
                $response.ContentLength64 = $content.Length
                $response.OutputStream.Write($content, 0, $content.Length)
            } elseif ($localPath -eq '/api/agendamentos') {
                $agendamentosData = @(
                    @{
                        id = 1
                        solicitacao = "AGR-001"
                        centro_custo_id = 1
                        propriedade_id = 1
                        secao = "A"
                        talhao = "T01"
                        produto_id = 1
                        etapa = "Plantio"
                        prazo_dias = 7
                        prazo = "2024-02-15"
                        status = "Pendente"
                        observacoes = "Aguardando condições climáticas"
                    },
                    @{
                        id = 2
                        solicitacao = "AGR-002"
                        centro_custo_id = 2
                        propriedade_id = 2
                        secao = "B"
                        talhao = "T02"
                        produto_id = 2
                        etapa = "Irrigação"
                        prazo_dias = 3
                        prazo = "2024-02-12"
                        status = "Em Andamento"
                        observacoes = "Sistema de irrigação instalado"
                    }
                ) | ConvertTo-Json
                
                $content = [System.Text.Encoding]::UTF8.GetBytes($agendamentosData)
                $response.ContentLength64 = $content.Length
                $response.OutputStream.Write($content, 0, $content.Length)
            } else {
                # Default API response
                $defaultData = @{ message = "API endpoint not implemented" } | ConvertTo-Json
                $content = [System.Text.Encoding]::UTF8.GetBytes($defaultData)
                $response.ContentLength64 = $content.Length
                $response.OutputStream.Write($content, 0, $content.Length)
            }
        } else {
            # Handle static files
            if ($localPath -eq '/') {
                $localPath = '/index.html'
            }
            
            $publicPath = Join-Path $PSScriptRoot "public"
            $filePath = Join-Path $publicPath $localPath.TrimStart('/')
            
            Write-Host "Tentando servir arquivo: $filePath"
            
            if (Test-Path $filePath) {
            $content = [System.IO.File]::ReadAllBytes($filePath)
            $response.ContentLength64 = $content.Length
            
            # Set content type based on file extension
            $extension = [System.IO.Path]::GetExtension($filePath).ToLower()
            switch ($extension) {
                '.html' { $response.ContentType = 'text/html; charset=utf-8' }
                '.css'  { $response.ContentType = 'text/css' }
                '.js'   { $response.ContentType = 'application/javascript' }
                '.json' { $response.ContentType = 'application/json' }
                default { $response.ContentType = 'application/octet-stream' }
            }
            
            Write-Host "Servindo arquivo: $filePath (Tipo: $($response.ContentType))"
            $response.OutputStream.Write($content, 0, $content.Length)
        } else {
            Write-Host "Arquivo não encontrado: $filePath"
            $response.StatusCode = 404
            $errorContent = [System.Text.Encoding]::UTF8.GetBytes("404 - Arquivo não encontrado: $localPath")
            $response.ContentLength64 = $errorContent.Length
            $response.OutputStream.Write($errorContent, 0, $errorContent.Length)
        }
    }
        
        $response.Close()
    }
} finally {
    $listener.Stop()
}