# Slide Generator (LuaLaTeX)

Repositório replicador de apresentações em **LuaLaTeX (Beamer + TikZ)** baseado em um *Slide Design System* próprio. Em vez de pedir para a IA improvisar slides genéricos, cada apresentação é montada selecionando arquétipos rígidos de um catálogo documentado e preenchendo seus slots dentro de regras editoriais estritas.

## Estrutura do Repositório

```text
slide_generator/
├── AGENTS.md                  # Instruções automáticas para agentes de IA
├── README.md                  # Documentação geral
├── context/                   # Direcionamento, catálogo de modelos e guia editorial
│   ├── WORKFLOW.md            # Procedimento ponta a ponta de geração e revisão visual
│   ├── CATALOG.md             # Propósito, slots e regras de cada arquétipo
│   └── STYLE_GUIDE.md         # Gramática editorial, orçamento de texto e paleta
├── theme/                     # Identidade visual travada
│   ├── slide_theme.sty        # Paleta, tipografia, primitivas TikZ e macros de slides
│   ├── fonts/                 # Fontes Fira Sans (.ttf) embutidas no projeto
│   └── media/                 # Logos institucionais reutilizáveis (UFES, LAB-AIR)
├── templates/                 # 33 exemplos mínimos compiláveis (39 variações) + deck_starter.tex
├── scripts/
│   └── build.sh               # Compilação (2 passadas LuaLaTeX) + geração de PNGs de revisão
└── projects/                  # Apresentações (1 pasta por projeto)
    └── _template/             # Molde com inputs/, slides.tex e output/
```

## Requisitos

- `lualatex` com `texlive-luatex` (para carregar `Fira Sans` e `Open Sans` via `fontspec`)
- `pdftoppm` (pacote `poppler-utils`) para exportar PNGs de inspeção visual

No Ubuntu/Debian:

```bash
sudo apt update && sudo apt install -y texlive-luatex texlive-latex-extra texlive-pictures fonts-open-sans poppler-utils
```

*(As fontes `Fira Sans` já acompanham o repositório em `theme/fonts/`. Enquanto `texlive-luatex` não estiver instalado, o tema usa fallback automático para `TeX Gyre Heros`.)*

## Como criar uma nova apresentação

**Via agente (recomendado):** abra um chat neste workspace e peça diretamente:
> *"Se contextualize do diretório e crie um novo projeto com o título `<Título da Apresentação>`."*

O agente cria automaticamente `projects/<slug>/` a partir de `projects/_template/` com o título preenchido em `slides.tex`. Depois, basta colocar seus materiais (artigos, notas, gráficos, fotos, tabelas) em `projects/<slug>/inputs/` e pedir para gerar os slides.

**Manualmente:**
1. Copie a pasta molde `projects/_template/` para `projects/<nome-do-projeto>/`.
2. Coloque seus materiais de referência em `projects/<nome-do-projeto>/inputs/`.
3. Compile a qualquer momento a partir da raiz:

```bash
./scripts/build.sh projects/<nome-do-projeto>
```

O PDF final é salvo em `projects/<nome-do-projeto>/output/<nome-do-projeto>.pdf` e os PNGs de conferência em `projects/<nome-do-projeto>/build/preview/`.

## Evoluindo o catálogo com novos templates

Quando precisar de um layout que ainda não existe, peça ao agente para criar um novo template seguindo o protocolo de [context/CATALOG.md](context/CATALOG.md) (implementação da macro em `theme/slide_theme.sty`, exemplo em `templates/<NN>_<slug>.tex`, registro do propósito no catálogo e validação visual em PNG).
