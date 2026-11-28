# KLBF Lab: the players' zip (release.yml, and a local dry run). Only our own files: never any file of the
# title, and no third-party binary (the launcher fetches Microsoft's Agility SDK and AMD's FSR DLLs from
# their official sources on the first start, Install-KlbfComponent in launcher-menu.ps1).
#
#   .\scripts\package-release.ps1 -Tag v1.0.0 -Victory target\diag\victory.exe -Out dist
#
# The zip: victory.exe, play.ps1, launcher-menu.ps1, "Neves Launcher Lite.cmd", brand assets, README.txt,
# LICENSE, VERSION and SHA256SUMS.txt, at its root (the updater's zip). A user zip is beside it.
param(
    [Parameter(Mandatory)][string]$Tag,
    [Parameter(Mandatory)][string]$Victory,
    [Parameter(Mandatory)][string]$Out,
    # Where play.ps1, launcher-menu.ps1, LICENSE and the icon come from (default: this repository)
    [string]$Source
)
$ErrorActionPreference = 'Stop'
# Windows PowerShell 5.1 leaves $PSScriptRoot empty in param defaults (BUILD.md runs it with powershell -File)
if (-not $Source) { $Source = Split-Path -Parent $PSScriptRoot }

# (27/11) The same name for every release: the extracted folder keeps it across updates (the version is
# in VERSION, the release tag and the window)
$name = 'KLBF-Lab-win64'
$stage = Join-Path $Out $name
$zip = Join-Path $Out "$name.zip"
if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
if (Test-Path -LiteralPath $zip) { Remove-Item -LiteralPath $zip -Force }
New-Item -ItemType Directory -Force -Path $stage | Out-Null

Copy-Item -LiteralPath $Victory -Destination (Join-Path $stage 'victory.exe')
foreach ($f in 'play.ps1', 'launcher-menu.ps1', 'LICENSE', 'README.md', 'README.upstream.md') { Copy-Item -LiteralPath (Join-Path $Source $f) -Destination $stage }
Copy-Item -LiteralPath (Join-Path $Source 'apps\victory\neves-launcher-lite.ico') -Destination (Join-Path $stage 'neves-launcher-lite.ico')
Copy-Item -LiteralPath (Join-Path $Source 'docs\neves-launcher-lite.png') -Destination (Join-Path $stage 'neves-launcher-lite.png')

# The starter, the same text the launcher writes beside a desktop shortcut
. (Join-Path $Source 'launcher-menu.ps1')
Set-Content -LiteralPath (Join-Path $stage 'Neves Launcher Lite.cmd') -Value (Get-KlbfStarterText) -Encoding ascii

Set-Content -LiteralPath (Join-Path $stage 'README.txt') -Encoding utf8 -Value @"
Neves Launcher Lite $Tag (Windows, 64 bits)

1. Extraia os arquivos em qualquer pasta.
2. Abra a pasta "Neves Launcher Lite" e clique duas vezes em "Neves Launcher Lite.cmd" (o Windows pode ocultar a extensão ".cmd"). Depois, você também pode usar o atalho criado na área de trabalho.
3. Selecione a pasta da sua própria cópia do jogo.
4. Clique em Jogar.

Aviso do Microsoft Defender SmartScreen: o Neves Launcher Lite não possui assinatura digital. Se o Windows informar que protegeu o computador, clique em "Mais informações" e depois em "Executar assim mesmo". Se perguntar se deseja abrir o "Neves Launcher Lite", clique em "Abrir".

Se o programa não iniciar (nada acontecer ao clicar duas vezes em "Neves Launcher Lite.cmd"):
1. Clique com o botão direito no arquivo ZIP, escolha Propriedades, marque "Desbloquear", clique em OK e extraia os arquivos novamente.
2. Outra opção é clicar com o botão direito em play.ps1 e selecionar "Executar com o PowerShell".
Se o launcher apresentar um erro, a mensagem explicará o motivo. Os detalhes ficam em
Saved Games\KLBF Lab\logs\launcher-error.txt. Anexe esse arquivo ao relatar o problema.

Na primeira inicialização, dois componentes oficiais são baixados uma vez para esta pasta, e os arquivos são verificados:
DirectX 12 Agility SDK da Microsoft (pelo NuGet da Microsoft) e AMD FSR (AMD FidelityFX SDK v2.4.0,
pelo GitHub da AMD). As respectivas licenças acompanham os arquivos. Sem conexão com a internet, o AMD FSR não será instalado e será usado o redimensionador de imagem integrado ao jogo. Conecte-se à internet e inicie o programa novamente para instalar o FSR.

Os arquivos do jogo não estão incluídos: o Neves Launcher Lite executa somente a sua própria cópia. Consulte LICENSE e README.md para obter informações sobre a licença e o uso. Os créditos do projeto de origem estão em README.upstream.md.
Código-fonte e ajuda: https://github.com/euvictormonte/neveslauncherlite
Para compilar o projeto, consulte BUILD.md no repositório.
"@
# (low-end beta) A beta tag (v26.11.3-lowend-beta1) says so at the top: untested, experimental switches off
if ($Tag -match '-beta') {
    $readme = Join-Path $stage 'README.txt'
    Set-Content -LiteralPath $readme -Encoding utf8 -Value ("VERSÃO BETA, NÃO TESTADA: versão de avaliação. Todas as opções experimentais (Configurações, aba Experimental) vêm desativadas por padrão." + [Environment]::NewLine + [Environment]::NewLine + (Get-Content -LiteralPath $readme -Raw))
}

# The version the launcher shows and compares with GitHub's latest release (Get-KlbfVersion)
Set-Content -LiteralPath (Join-Path $stage 'VERSION') -Value $Tag -Encoding ascii

# Every file's hash, sha256sum style (sha256sum -c SHA256SUMS.txt checks them)
$files = Get-ChildItem -LiteralPath $stage -File | Sort-Object Name
$sums = $files | ForEach-Object { '{0} *{1}' -f (Get-FileHash -Algorithm SHA256 -LiteralPath $_.FullName).Hash.ToLower(), $_.Name }
[IO.File]::WriteAllText((Join-Path $stage 'SHA256SUMS.txt'), ($sums -join "`n") + "`n")

Add-Type -AssemblyName System.IO.Compression.FileSystem
[IO.Compression.ZipFile]::CreateFromDirectory($stage, $zip, [IO.Compression.CompressionLevel]::Optimal, $false)

# (v26.11.4) KLBF-Lab.zip, for people: the same files inside a top folder "KLBF Lab\" (extracting the flat zip
# spills them loose). KLBF-Lab-win64.zip stays flat: the updater (v26.11.2 on) downloads that one.
$folderRoot = Join-Path $Out 'folder'
$folder = Join-Path $folderRoot 'Neves Launcher Lite'
$zip2 = Join-Path $Out 'Neves-Launcher-Lite.zip'
foreach ($p in $folderRoot, $zip2) { if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Recurse -Force } }
New-Item -ItemType Directory -Force -Path $folderRoot | Out-Null
Copy-Item -LiteralPath $stage -Destination $folder -Recurse
[IO.Compression.ZipFile]::CreateFromDirectory($folder, $zip2, [IO.Compression.CompressionLevel]::Optimal, $true)
# Only the flat zip's path is returned (release.yml and tests use it); KLBF-Lab.zip is beside it.
$zip
