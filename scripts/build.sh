#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Uso: $0 projects/<nome-do-projeto> [arquivo.tex]" >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
CALLER_PWD="$(pwd)"

PROJECT_ARG="${1%/}"
if [[ "$PROJECT_ARG" = /* ]]; then
  PROJECT_DIR="$PROJECT_ARG"
else
  PROJECT_DIR="$REPO_ROOT/$PROJECT_ARG"
fi

if [ ! -d "$PROJECT_DIR" ]; then
  echo "Erro: diretório do projeto não encontrado: $PROJECT_DIR" >&2
  exit 1
fi

PROJECT_DIR="$(cd "$PROJECT_DIR" && pwd)"
PROJECT_NAME="$(basename "$PROJECT_DIR")"

if [ $# -ge 2 ]; then
  if [[ "$2" = /* ]]; then
    TEX_FILE="$2"
  elif [ -f "$CALLER_PWD/$2" ]; then
    TEX_FILE="$CALLER_PWD/$2"
  else
    TEX_FILE="$REPO_ROOT/$2"
  fi
else
  TEX_FILE="$PROJECT_DIR/slides.tex"
fi

if [ ! -f "$TEX_FILE" ]; then
  echo "Erro: arquivo LaTeX não encontrado: $TEX_FILE" >&2
  exit 1
fi

BUILD_DIR="$PROJECT_DIR/build"
PREVIEW_DIR="$BUILD_DIR/preview"
OUTPUT_DIR="$PROJECT_DIR/output"
JOB_NAME="$(basename "$TEX_FILE" .tex)"

mkdir -p "$BUILD_DIR" "$PREVIEW_DIR" "$OUTPUT_DIR"
rm -f "$PREVIEW_DIR"/slide*.png

cd "$REPO_ROOT"

compile_pass() {
  local log_file="$1"
  if ! TEXINPUTS=".:$REPO_ROOT/theme:" lualatex -interaction=nonstopmode -halt-on-error -output-directory="$BUILD_DIR" "$TEX_FILE" > "$log_file" 2>&1; then
    echo "Erro na compilação LaTeX. Últimas linhas de $log_file:" >&2
    tail -n 25 "$log_file" >&2
    exit 1
  fi
}

echo "[1/3] Compilando $TEX_FILE (2 passadas LuaLaTeX)..."
compile_pass "$BUILD_DIR/compile_pass1.log"
compile_pass "$BUILD_DIR/compile_pass2.log"

PDF_BUILT="$BUILD_DIR/${JOB_NAME}.pdf"
PDF_FINAL="$OUTPUT_DIR/${PROJECT_NAME}.pdf"
cp "$PDF_BUILT" "$PDF_FINAL"

echo "[2/3] Exportando PNGs de revisão visual..."
if command -v pdftoppm >/dev/null 2>&1; then
  pdftoppm -png -r 120 "$PDF_FINAL" "$PREVIEW_DIR/slide"
else
  echo "Aviso: pdftoppm não encontrado; pulando exportação de PNGs." >&2
fi

echo "[3/3] Concluído!"
echo "  PDF final : $PDF_FINAL"
echo "  Previews  : $PREVIEW_DIR/"
