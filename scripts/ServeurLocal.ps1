param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Demarrer', 'Arreter')]
    [string]$Action
)

$ErrorActionPreference = 'Stop'
$web = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
$etat = Join-Path $web '.serveur-local'
$fichierPid = Join-Path $etat 'serveur.pid'
$vite = Join-Path $web 'node_modules/vite/bin/vite.js'
$port = 4173
$base = '/CGLLMv0.1/'
$url = "http://127.0.0.1:$port$base"
New-Item -ItemType Directory -Force -Path $etat | Out-Null
$verrou = [IO.File]::Open((Join-Path $etat 'operation.lock'), 'OpenOrCreate', 'ReadWrite', 'None')

try {
    $serveur = $null
    if (Test-Path -LiteralPath $fichierPid) {
        $identifiant = 0
        if ([int]::TryParse([IO.File]::ReadAllText($fichierPid), [ref]$identifiant)) {
            $serveur = Get-CimInstance Win32_Process -Filter "ProcessId=$identifiant" |
                Where-Object { $_.Name -eq 'node.exe' -and $_.CommandLine -and
                    $_.CommandLine.Contains($vite) -and $_.CommandLine.Contains("--port $port") }
        }
        if (!$serveur) { Remove-Item -LiteralPath $fichierPid }
    }

    if ($Action -eq 'Arreter') {
        if ($serveur) {
            $processus = Get-Process -Id $serveur.ProcessId -ErrorAction SilentlyContinue
            if ($processus) {
                Stop-Process -InputObject $processus
                if (!$processus.WaitForExit(5000)) { throw 'Le serveur local est encore en cours d arret.' }
            }
            Remove-Item -LiteralPath $fichierPid
        }
        Write-Host 'Serveur React local arrete.'
        return
    }

    if ($serveur) {
        Write-Host "Serveur React actif sur $url"
        return
    }
    if (Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue) {
        throw "Le port $port est deja utilise par un autre serveur."
    }

    $marqueur = Join-Path $env:LOCALAPPDATA 'DriftRck/node-path.txt'
    $node = if (Test-Path -LiteralPath $marqueur) { [IO.File]::ReadAllText($marqueur).Trim() }
    if (!$node -or !(Test-Path -LiteralPath $node -PathType Leaf)) {
        $node = (Get-Command node.exe -ErrorAction SilentlyContinue).Source
    }
    if (!$node) { throw 'Node.js 22.12 ou plus recent est necessaire.' }

    $npm = Join-Path (Split-Path -Parent $node) 'npm.cmd'
    if (!(Test-Path -LiteralPath $npm)) { throw 'npm.cmd est introuvable a cote de Node.js.' }
    $ancienPath = $env:Path
    $ancienExport = $env:RCK_UNITY_BUILD
    $processus = $null
    Push-Location -LiteralPath $web
    try {
        $env:Path = "$(Split-Path -Parent $node);$ancienPath"
        $env:RCK_UNITY_BUILD = (Resolve-Path -LiteralPath (Join-Path $web '../BuildageWEBGL')).Path
        $empreinte = (Get-FileHash -LiteralPath 'package-lock.json').Hash
        $fichierEmpreinte = Join-Path $etat 'dependances.sha256'
        if (!(Test-Path -LiteralPath $vite) -or !(Test-Path -LiteralPath $fichierEmpreinte) -or
            [IO.File]::ReadAllText($fichierEmpreinte) -ne $empreinte) {
            & $npm ci --no-audit --no-fund
            if ($LASTEXITCODE -ne 0) { throw "Installation npm echouee (code $LASTEXITCODE)." }
            [IO.File]::WriteAllText($fichierEmpreinte, $empreinte)
        }
        & $node 'scripts/build.mjs'
        if ($LASTEXITCODE -ne 0) { throw "Compilation React echouee (code $LASTEXITCODE)." }

        $sortie = Join-Path $etat 'serveur.log'
        $erreurs = Join-Path $etat 'serveur-erreurs.log'
        $arguments = '"{0}" preview --host 127.0.0.1 --port {1} --strictPort --base {2}' -f $vite, $port, $base
        $processus = Start-Process -FilePath $node -ArgumentList $arguments -WorkingDirectory $web -WindowStyle Hidden -PassThru -RedirectStandardOutput $sortie -RedirectStandardError $erreurs
        $echeance = [DateTime]::UtcNow.AddSeconds(15)
        do {
            if ($processus.HasExited) { throw "Vite s'est arrete. Consulte $erreurs." }
            try {
                $reponse = Invoke-WebRequest -UseBasicParsing -Uri $url -TimeoutSec 2
            } catch {
                Start-Sleep -Milliseconds 250
                continue
            }
            if ($reponse.StatusCode -eq 200) {
                [IO.File]::WriteAllText($fichierPid, [string]$processus.Id)
                Write-Host "Serveur React actif sur $url"
                $processus = $null
                return
            }
        } while ([DateTime]::UtcNow -lt $echeance)
        throw "Vite ne repond pas sur $url. Consulte $erreurs."
    } finally {
        if ($processus -and !$processus.HasExited) { Stop-Process -InputObject $processus }
        Pop-Location
        $env:Path = $ancienPath
        $env:RCK_UNITY_BUILD = $ancienExport
    }
} finally {
    $verrou.Dispose()
}
