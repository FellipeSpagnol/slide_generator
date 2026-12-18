<#
.SYNOPSIS
  Compila uma apresentacao LaTeX em projects/<nome> no Windows (2 passadas LuaLaTeX)
  e exporta PNGs de revisao visual via pdftoppm.

.EXAMPLE
  .\scripts\build.ps1 projects\meu-projeto
  .\scripts\build.ps1 projects\meu-projeto projects\meu-projeto\slides.tex
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory = $true, Position = 0)]
  [string]$ProjectPath,

  [Parameter(Mandatory = $false, Position = 1)]
  [string]$TexFileArg
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot  = (Resolve-Path (Join-Path $ScriptDir "..")).Path
$CallerPwd = (Get-Location).Path

$CleanArg = $ProjectPath.TrimEnd('\', '/')
if ([System.IO.Path]::IsPathRooted($CleanArg)) {
  $ProjectDirRaw = $CleanArg
} else {
  $ProjectDirRaw = Join-Path $RepoRoot $CleanArg
}

if (-not (Test-Path -LiteralPath $ProjectDirRaw -PathType Container)) {
  Write-Error "Diretorio do projeto nao encontrado: $ProjectDirRaw"
  exit 1
}

$ProjectDir  = (Resolve-Path -LiteralPath $ProjectDirRaw).Path
$ProjectName = Split-Path -Leaf $ProjectDir

if ($TexFileArg) {
  if ([System.IO.Path]::IsPathRooted($TexFileArg)) {
    $TexFile = $TexFileArg
  } elseif (Test-Path -LiteralPath (Join-Path $CallerPwd $TexFileArg) -PathType Leaf) {
    $TexFile = (Resolve-Path -LiteralPath (Join-Path $CallerPwd $TexFileArg)).Path
  } else {
    $TexFile = Join-Path $RepoRoot $TexFileArg
  }
} else {
  $TexFile = Join-Path $ProjectDir "slides.tex"
}

if (-not (Test-Path -LiteralPath $TexFile -PathType Leaf)) {
  Write-Error "Arquivo LaTeX nao encontrado: $TexFile"
  exit 1
}

if (-not (Get-Command lualatex -ErrorAction SilentlyContinue)) {
  Write-Error "lualatex nao encontrado no PATH. Instale o TeX Live ou MiKTeX (veja README.md)."
  exit 1
}

$BuildDir   = Join-Path $ProjectDir "build"
$PreviewDir = Join-Path $BuildDir "preview"
$OutputDir  = Join-Path $ProjectDir "output"
$JobName    = [System.IO.Path]::GetFileNameWithoutExtension($TexFile)

New-Item -ItemType Directory -Force -Path $BuildDir, $PreviewDir, $OutputDir | Out-Null
Get-ChildItem -Path $PreviewDir -Filter "slide*.png" -ErrorAction SilentlyContinue | Remove-Item -Force

# Converte caminhos para barras '/' para evitar interpretacao de sequencias \ no LuaLaTeX
$TexFilePosix  = $TexFile -replace '\\', '/'
$BuildDirPosix = $BuildDir -replace '\\', '/'
$ThemeDirPosix = (Join-Path $RepoRoot "theme") -replace '\\', '/'

function Invoke-LuaLaTeXPass {
  param([string]$LogFile)
  & lualatex -interaction=nonstopmode -halt-on-error "-output-directory=$BuildDirPosix" "$TexFilePosix" *> $LogFile
  if ($LASTEXITCODE -ne 0) {
    Write-Host "Erro na compilacao LaTeX. Ultimas linhas de ${LogFile}:" -ForegroundColor Red
    if (Test-Path -LiteralPath $LogFile) {
      Get-Content -LiteralPath $LogFile -Tail 25 | ForEach-Object { Write-Host $_ }
    }
    exit $LASTEXITCODE
  }
}

$PrevTexInputs = $env:TEXINPUTS
Push-Location $RepoRoot
try {
  $env:TEXINPUTS = ".;$ThemeDirPosix;$PrevTexInputs"

  Write-Host "[1/3] Compilando $TexFile (2 passadas LuaLaTeX)..."
  Invoke-LuaLaTeXPass -LogFile (Join-Path $BuildDir "compile_pass1.log")
  Invoke-LuaLaTeXPass -LogFile (Join-Path $BuildDir "compile_pass2.log")

  $PdfBuilt = Join-Path $BuildDir "$JobName.pdf"
  $PdfFinal = Join-Path $OutputDir "$ProjectName.pdf"
  Copy-Item -LiteralPath $PdfBuilt -Destination $PdfFinal -Force

  Write-Host "[2/3] Exportando PNGs de revisao visual..."
  if (Get-Command pdftoppm -ErrorAction SilentlyContinue) {
    & pdftoppm -png -r 120 "$PdfFinal" (Join-Path $PreviewDir "slide")
    if ($LASTEXITCODE -ne 0) {
      Write-Warning "pdftoppm retornou codigo $LASTEXITCODE ao gerar previews."
    }
  } else {
    Write-Warning "pdftoppm nao encontrado no PATH; pulando exportacao de PNGs (instale Poppler: winget install oschwartz10612.Poppler)."
  }

  Write-Host "[3/3] Concluido!"
  Write-Host "  PDF final : $PdfFinal"
  Write-Host "  Previews  : $PreviewDir"
} finally {
  $env:TEXINPUTS = $PrevTexInputs
  Pop-Location
}
