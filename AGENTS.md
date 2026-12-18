# AGENTS.md — Instruções do Repositório `slide_generator`

Este repositório é um **Slide Design System** em `LuaLaTeX` baseado em uma identidade visual geométrica própria (hexágonos, banners pontiagudos e setas chevron). O objetivo é gerar apresentações fiéis a esse padrão, enxutas e sem estética genérica de IA.

## Leitura obrigatória antes de gerar qualquer slide

Sempre que o usuário pedir uma apresentação nova ou edição de um projeto em `projects/<nome>/`:

1. Leia [context/WORKFLOW.md](context/WORKFLOW.md) e siga todas as etapas na ordem.
2. Consulte [context/CATALOG.md](context/CATALOG.md) para escolher **apenas** arquétipos oficiais do sistema (nunca improvise layouts livres em TikZ solto quando houver arquétipo correspondente).
3. Aplique integralmente [context/STYLE_GUIDE.md](context/STYLE_GUIDE.md) (orçamento de palavras, regra de títulos e clichês banidos).

## Regras inegociáveis

- **Criação de novo projeto sob demanda:** se o usuário pedir para criar um novo projeto com um título `X` (ex.: *"se contextualize do diretório e crie um novo projeto com o título X"*), execute primeiro a **Etapa 0** de [context/WORKFLOW.md](context/WORKFLOW.md) — gere o slug em `kebab-case`, copie `projects/_template/` para `projects/<slug>/`, pré-preencha o título em `slides.tex` e oriente o usuário sobre `projects/<slug>/inputs/` (ou prossiga para a Etapa 1 se o conteúdo já tiver sido fornecido).
- **Nunca altere `theme/slide_theme.sty`** ao gerar um deck comum (cores, fontes e primitivas são travadas). Alterações em `theme/` só acontecem quando o usuário pedir explicitamente a criação ou evolução de um template/arquétipo — nesse caso, siga integralmente a seção **Diretrizes para Criação e Registro de Novos Templates** em [context/CATALOG.md](context/CATALOG.md).
- **Todo projeto novo vive em `projects/<nome>/` (ignorado pelo Git; apenas `projects/_template/` é versionado):** leia os materiais de entrada em `projects/<nome>/inputs/` (ou na raiz do projeto, excluindo `output/` e `build/`), gere `projects/<nome>/slides.tex`, compile via `./scripts/build.sh projects/<nome>` (Linux/macOS/WSL) ou `.\scripts\build.ps1 projects\<nome>` (Windows PowerShell) e entregue o PDF final em `projects/<nome>/output/<nome>.pdf`.
- **Verificação visual obrigatória:** após compilar (`build.sh` ou `build.ps1`), inspecione **todos** os PNGs gerados em `projects/<nome>/build/preview/` antes de dar a apresentação como concluída (cheque cortes, vazamento de texto em pontas de hexágonos, sobreposição e alinhamento).
