[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0, ValueFromRemainingArguments = $true)]
    [string[]] $Url,
    [string] $Pasta = (Join-Path (Get-Location) 'fotos-codex'),
    [switch] $SemClipboard,
    [switch] $NaoAbrirPasta
)

$ErrorActionPreference = 'Stop'
$null = New-Item -ItemType Directory -Path $Pasta -Force
$Pasta = (Resolve-Path -LiteralPath $Pasta).Path
$baixadas = [System.Collections.Generic.List[string]]::new()
$extensoes = @('.jpg', '.jpeg', '.png', '.gif', '.webp', '.bmp', '.tif', '.tiff', '.avif', '.heic')

foreach ($endereco in $Url) {
    $uri = $null
    if (-not [Uri]::TryCreate($endereco, [UriKind]::Absolute, [ref]$uri) -or $uri.Scheme -notin @('http', 'https')) {
        Write-Warning "URL ignorada (use http ou https): $endereco"
        continue
    }

    $nome = [Uri]::UnescapeDataString([IO.Path]::GetFileName($uri.AbsolutePath))
    if ([string]::IsNullOrWhiteSpace($nome)) { $nome = 'foto.jpg' }
    $nome = $nome -replace '[<>:"/\\|?*]', '_'
    if ([IO.Path]::GetExtension($nome).ToLowerInvariant() -notin $extensoes) { $nome += '.jpg' }
    $destino = Join-Path $Pasta $nome
    $base = [IO.Path]::GetFileNameWithoutExtension($destino)
    $ext = [IO.Path]::GetExtension($destino)
    $n = 1
    while (Test-Path -LiteralPath $destino) {
        $destino = Join-Path $Pasta ("{0}-{1}{2}" -f $base, $n, $ext)
        $n++
    }

    try {
        $resposta = Invoke-WebRequest -Uri $uri -OutFile $destino -PassThru -UseBasicParsing
        $tipo = [string]$resposta.Headers['Content-Type']
        if ($tipo -and $tipo -notmatch '^image/') {
            Remove-Item -LiteralPath $destino -Force
            Write-Warning "O endereço não retornou uma imagem ($tipo). Use o link direto da foto: $endereco"
            continue
        }
        $baixadas.Add($destino)
        Write-Host "Baixada: $destino" -ForegroundColor Green
    }
    catch {
        if (Test-Path -LiteralPath $destino) { Remove-Item -LiteralPath $destino -Force }
        Write-Warning "Falha ao baixar $endereco : $($_.Exception.Message)"
    }
}

if ($baixadas.Count -eq 0) {
    Write-Host 'Nenhuma foto foi baixada.' -ForegroundColor Yellow
    exit 1
}
if (-not $SemClipboard) {
    Set-Clipboard -Value ($baixadas -join [Environment]::NewLine)
    Write-Host 'Caminhos copiados para a área de transferência.' -ForegroundColor Cyan
}
if (-not $NaoAbrirPasta) {
    Invoke-Item -LiteralPath $Pasta
    Write-Host 'Arraste as fotos da pasta aberta para a conversa do Codex.' -ForegroundColor Cyan
}
Write-Host "Total: $($baixadas.Count) foto(s). Pasta: $Pasta"
