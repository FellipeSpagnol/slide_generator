# Slide Generator (LuaLaTeX)

Repositório replicador de apresentações em **LuaLaTeX (Beamer + TikZ)** baseado em um *Slide Design System* próprio. Em vez de pedir para a IA improvisar slides genéricos, cada apresentação é montada selecionando arquétipos rígidos de um catálogo documentado e preenchendo seus slots dentro de regras editoriais estritas.

## Estrutura do Repositório

```text
slide_generator/
├── AGENTS.md                  # Instruções automáticas para agentes de IA
├── README.md                  # Documentação geral (Linux e Windows)
├── context/                   # Direcionamento, catálogo de modelos e guia editorial
│   ├── WORKFLOW.md            # Procedimento ponta a ponta de geração e revisão visual
│   ├── CATALOG.md             # Propósito, slots e regras dos 33 templates
│   └── STYLE_GUIDE.md         # Gramática editorial, orçamento de texto e paleta
├── theme/                     # Identidade visual travada
│   ├── slide_theme.sty        # Paleta, tipografia, primitivas TikZ e macros de slides
│   ├── fonts/                 # Fontes Fira Sans e Open Sans (.ttf) embutidas no projeto
│   └── media/                 # Logos institucionais reutilizáveis (UFES, LAB-AIR)
├── templates/                 # 33 exemplos mínimos compiláveis (39 variações) + deck_starter.tex
├── scripts/
│   ├── build.sh               # Build no Linux / macOS / WSL (2 passadas LuaLaTeX + PNGs)
│   └── build.ps1              # Build nativo no Windows PowerShell (2 passadas LuaLaTeX + PNGs)
└── projects/                  # Apresentações locais (ignoradas no Git; só _template/ é versionado)
    └── _template/             # Molde com inputs/, slides.tex e output/
```

> **Versionamento de projetos:** o `.gitignore` ignora automaticamente todas as pastas criadas dentro de `projects/*` (mantendo apenas `projects/_template/` no Git), para que suas apresentações e arquivos de entrada permaneçam locais sem poluir o repositório.

## Requisitos

- `lualatex` com `luaotfload` (para carregar as fontes embutidas `Fira Sans` e `Open Sans` via `fontspec`)
- `pdftoppm` (`poppler`) para exportar PNGs de inspeção visual

*(As fontes **Fira Sans** e **Open Sans** já acompanham o repositório em `theme/fonts/` — não é necessário instalar fontes manualmente no sistema. Caso `luaotfload` não esteja instalado, o tema aplica fallback automático para `TeX Gyre Heros`.)*

### Linux (Ubuntu/Debian)

```bash
sudo apt update && sudo apt install -y texlive-luatex texlive-latex-extra texlive-pictures poppler-utils
```

### Windows

Você pode usar o repositório **nativamente no PowerShell** ou via **WSL** (seguindo as instruções de Linux acima):

1. **Instale uma distribuição LaTeX com `lualatex`** (escolha uma):
   - **TeX Live (recomendado):** instale via instalador oficial (`tug.org/texlive`) ou `winget`:
     ```powershell
     winget install --id TeXLive.TeXLive
     ```
   - **MiKTeX (mais leve):** instale via `winget install --id MiKTeX.MiKTeX` e, no *MiKTeX Console*, ative **"Always install missing packages on-the-fly"** (para baixar `beamer`, `pgf/tikz`, `xparse`, `fontspec` e `luaotfload` automaticamente na primeira compilação).
2. **Instale o Poppler (`pdftoppm`)** para gerar os PNGs de revisão visual:
   ```powershell
   winget install oschwartz10612.Poppler
   ```
   *(Alternativa via Scoop: `scoop install poppler`. Feche e reabra o terminal após instalar para atualizar o `PATH`. Caso `pdftoppm` não esteja instalado, o PDF ainda é compilado normalmente.)*
3. **Permissão de execução de scripts no PowerShell** *(apenas na primeira vez, caso o Windows bloqueie `.ps1`)*:
   ```powershell
   Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
   ```

## Como criar uma nova apresentação

**Via agente (recomendado):** abra um chat neste workspace e peça diretamente:
> *"Se contextualize do diretório e crie um novo projeto com o título `<Título da Apresentação>`."*

O agente cria automaticamente `projects/<slug>/` a partir de `projects/_template/` com o título preenchido em `slides.tex`. Depois, basta colocar seus materiais (artigos, notas, gráficos, fotos, tabelas) em `projects/<slug>/inputs/` e pedir para gerar os slides.

**Manualmente:**
1. Copie a pasta molde `projects/_template/` para `projects/<nome-do-projeto>/`.
2. Coloque seus materiais de referência em `projects/<nome-do-projeto>/inputs/`.
3. No `.tex`, referencie imagens sempre com barras normais `/` a partir da raiz do repositório (ex.: `projects/<nome-do-projeto>/inputs/grafico.png`), inclusive no Windows.
4. Compile a partir da raiz do repositório:

**Linux / macOS / WSL:**
```bash
./scripts/build.sh projects/<nome-do-projeto>
```

**Windows (PowerShell):**
```powershell
.\scripts\build.ps1 projects\<nome-do-projeto>
```

*(Se preferir rodar sem alterar a `ExecutionPolicy` do Windows: `powershell -ExecutionPolicy Bypass -File .\scripts\build.ps1 projects\<nome-do-projeto>`.)*

O PDF final é salvo em `projects/<nome-do-projeto>/output/<nome-do-projeto>.pdf` e os PNGs de conferência em `projects/<nome-do-projeto>/build/preview/`.

## Evoluindo o catálogo com novos templates

Quando precisar de um layout que ainda não existe, peça ao agente para criar um novo template seguindo o protocolo de [context/CATALOG.md](context/CATALOG.md) (implementação da macro em `theme/slide_theme.sty`, exemplo em `templates/<NN>_<slug>.tex`, registro do propósito no catálogo e validação visual em PNG).
