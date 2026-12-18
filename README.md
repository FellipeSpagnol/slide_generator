# Slide Generator (LuaLaTeX)

Repositório replicador de apresentações em **LuaLaTeX (Beamer + TikZ)** baseado em um *Slide Design System* próprio. Em vez de pedir para uma IA improvisar slides genéricos cheios de texto, cada apresentação é montada selecionando **templates geométricos rígidos** de um catálogo documentado e preenchendo seus slots dentro de regras editoriais estritas — com revisão visual automática via PNG.

## Exemplos de Templates Gerados

| Capa (`01_capa_um_logo`) | Foto Hexagonal + Blocos (`12_foto_hex_dois_blocos`) |
| :---: | :---: |
| ![Capa](docs/previews/01_capa.png) | ![Foto Hexagonal](docs/previews/02_foto_hex.png) |

| Equação LaTeX (`11_equacao_destaque`) | Comparativo (`24_comparativo_duas_colunas`) |
| :---: | :---: |
| ![Equação](docs/previews/03_equacao.png) | ![Comparativo](docs/previews/04_comparativo.png) |

| Fluxograma em Serpentina (`29_fluxo_serpentina_nove_etapas`) | Linha do Tempo 6 Colunas (`26_timeline_seis_colunas`) |
| :---: | :---: |
| ![Serpentina](docs/previews/05_serpentina.png) | ![Timeline](docs/previews/06_timeline.png) |

> Veja a lista completa dos **33 templates (39 variações visuais)** em [context/CATALOG.md](context/CATALOG.md).

---

## Estrutura do Repositório

```text
slide_generator/
├── AGENTS.md                  # Instruções automáticas para agentes de IA
├── LICENSE                    # Licença MIT do repositório
├── README.md                  # Documentação geral (Linux e Windows)
├── docs/
│   └── previews/              # Exemplos renderizados para vitrine do README
├── context/                   # Direcionamento, catálogo de modelos e guia editorial
│   ├── WORKFLOW.md            # Procedimento ponta a ponta de geração e revisão visual
│   ├── CATALOG.md             # Propósito, slots e regras dos 33 templates
│   └── STYLE_GUIDE.md         # Gramática editorial, orçamento de texto e paleta
├── theme/                     # Identidade visual travada
│   ├── slide_theme.sty        # Paleta, tipografia, primitivas TikZ e macros de slides
│   ├── fonts/                 # Fontes Fira Sans e Open Sans (.ttf) + licenças
│   └── media/                 # Logos institucionais reutilizáveis (substituíveis)
├── templates/                 # 33 exemplos mínimos compiláveis (39 variações) + deck_starter.tex
├── scripts/
│   ├── build.sh               # Build no Linux / macOS / WSL (2 passadas LuaLaTeX + PNGs)
│   └── build.ps1              # Build nativo no Windows PowerShell (2 passadas LuaLaTeX + PNGs)
└── projects/                  # Apresentações locais (ignoradas no Git; só _template/ é versionado)
    └── _template/             # Molde com inputs/, slides.tex e output/
```

> **Versionamento de projetos:** o `.gitignore` ignora automaticamente todas as pastas criadas dentro de `projects/*` (mantendo apenas `projects/_template/` no Git), para que suas apresentações e materiais de entrada permaneçam locais sem poluir o repositório.

---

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

---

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

---

## Como personalizar cores, fontes e logos

Para adaptar este Design System à sua própria identidade visual:
1. **Paleta de cores:** edite os tokens `\definecolor` no topo de [theme/slide_theme.sty](theme/slide_theme.sty) (`PrimaryDark`, `SecondaryTeal`, `AccentLime`, `BgWhite`, `MutedGray`) e atualize [context/STYLE_GUIDE.md](context/STYLE_GUIDE.md).
2. **Fontes:** substitua os arquivos `.ttf` em [theme/fonts/](theme/fonts/) e ajuste os nomes em `\newfontfamily` dentro de [theme/slide_theme.sty](theme/slide_theme.sty).
3. **Logos institucionais:** substitua os arquivos em [theme/media/](theme/media/) ou passe o caminho do seu logo no parâmetro opcional de `\SlideCapa`, `\SlideCapaDoisLogos`, `\SlideDivisor` e `\SlideEncerramento`.

## Evoluindo o catálogo com novos templates

Quando precisar de um layout que ainda não existe, peça ao agente para criar um novo template seguindo o protocolo de [context/CATALOG.md](context/CATALOG.md) (implementação da macro em `theme/slide_theme.sty`, exemplo em `templates/<NN>_<slug>.tex`, registro do propósito no catálogo e validação visual em PNG).

---

## Licença e Créditos

- O código-fonte, scripts e templates deste repositório estão licenciados sob a **MIT License** — veja [LICENSE](LICENSE).
- As fontes embutidas em [theme/fonts/](theme/fonts/) seguem suas licenças originais (**SIL OFL 1.1** para *Fira Sans* e **Apache License 2.0** para *Open Sans*) — veja [theme/fonts/LICENSES.md](theme/fonts/LICENSES.md).
- Os logotipos institucionais de exemplo em [theme/media/](theme/media/) (*UFES* e *LAB-AIR*) são marcas de suas respectivas instituições e não são cobertos pela licença MIT.
