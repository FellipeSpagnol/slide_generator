# WORKFLOW — Procedimento para Geração de Apresentações

Este documento define o fluxo obrigatório para transformar materiais de entrada em uma apresentação final fiel ao Design System do repositório.

---

## Etapa 0 — Inicialização de Novo Projeto (`projects/<slug>/`)

Execute esta etapa sempre que o usuário pedir para criar uma nova apresentação ou projeto a partir de um título `X` (por exemplo: *"se contextualize do diretório e crie um novo projeto com o título X"*):

1. **Gerar o nome da pasta (`slug`):** converta o título `X` para `kebab-case` (letras minúsculas, sem acentos ou caracteres especiais, espaços substituídos por `-`).
   - *Exemplo:* `"Controle Preditivo de Drones"` → `projects/controle-preditivo-de-drones/`.
   - Se a pasta já existir, **não sobrescreva** — avise o usuário e confirme se deseja reutilizá-la ou escolher outro nome.
2. **Copiar o molde:** copie integralmente `projects/_template/` para `projects/<slug>/`, preservando `inputs/`, `output/` e `slides.tex`.
3. **Pré-preencher `slides.tex`:** substitua o placeholder `Título da Apresentação` em `projects/<slug>/slides.tex` pelo título `X` informado (e preencha subtítulo/autores caso o usuário já os tenha fornecido).
4. **Decidir a continuação:**
   - **Se o usuário ainda não forneceu materiais/conteúdo:** confirme a criação da pasta com links clicáveis para `projects/<slug>/inputs/` e `projects/<slug>/slides.tex`, e aguarde ele popular `inputs/` ou enviar o conteúdo no chat.
   - **Se o usuário já forneceu os materiais/conteúdo:** siga imediatamente para a **Etapa 1**.

---

## Etapa 1 — Inventário da entrada (`projects/<nome>/`)

1. Identifique a pasta do projeto em `projects/<nome>/`.
2. Leia todos os materiais de referência disponíveis em `projects/<nome>/inputs/` (e quaisquer arquivos soltos na raiz de `projects/<nome>/`, ignorando `output/` e `build/`):
   - Textos, notas, roteiros, PDFs, tabelas ou resultados experimentais.
   - Imagens, fotos, gráficos ou diagramas que devam aparecer nos slides (registre os caminhos relativos a partir da raiz do repositório, ex.: `projects/<nome>/inputs/grafico.png`).
3. Identifique metadados da capa: **título**, **subtítulo/disciplina**, **autores** e **logos institucionais** desejados em `theme/media/`. Se algum dado essencial (ex.: autores ou contexto da apresentação) não estiver nos arquivos, pergunte antes ou sinalize claramente como placeholder.

---

## Etapa 2 — Planejamento e Mapeamento de Arquétipos

Antes de escrever qualquer código LaTeX, estruture o roteiro slide a slide (mentalmente ou apresentando ao usuário em projetos grandes):

1. Quebre o conteúdo em **uma ideia central por slide**.
2. Para cada slide, escolha **exatamente um template** em [CATALOG.md](CATALOG.md) que melhor transmita a estrutura lógica daquela ideia (ex.: comparação → `24_comparativo_duas_colunas` / `25_comparativo_matriz_criterios`; sequência de etapas → `27_fluxo_linear_tres_etapas` / `29_fluxo_serpentina_nove_etapas`; gráfico/plot → `05_figura_pura` a `10_duas_figuras_lado_a_lado`; equação → `11_equacao_destaque`).
   - Se durante um projeto surgir uma necessidade estrutural que nenhum template existente atende bem sem forçar o layout, **não improvise em segredo**: proponha ao usuário a criação de um novo template seguindo o protocolo em [CATALOG.md](CATALOG.md#diretrizes-para-criação-e-registro-de-novos-templates).
3. **Nunca force texto excessivo** em um único slide. Se uma ideia ultrapassar o orçamento de palavras do arquétipo, divida em dois slides ou sintetize para frases-chave conforme [STYLE_GUIDE.md](STYLE_GUIDE.md).
4. Verifique se há ritmo visual (evite repetir o mesmo arquétipo mais de 3 vezes seguidas, salvo quando for uma série deliberada de resultados/evidências).

---

## Etapa 3 — Geração do `slides.tex`

1. Crie ou atualize `projects/<nome>/slides.tex` a partir de `\documentclass[aspectratio=169]{beamer}` e `\usepackage{theme/slide_theme}`.
2. Use as macros e ambientes de alto nível do tema (`\Slide...` / `Slide...`) seguindo os exemplos de `templates/`.
3. **Regras de higiene de código:**
   - **Não** modifique `theme/slide_theme.sty` em decks comuns.
   - **Não** invente cores fora da paleta oficial (`PrimaryDark`, `SecondaryTeal`, `AccentLime`, `BgWhite`, `MutedGray` e os tokens semânticos `KpiGreen`, `KpiYellow`, `KpiRed` restritos a cards de KPI).
   - Use caminhos de imagens relativos à raiz do repositório com barras normais `/` (`projects/<nome>/inputs/...` ou `theme/media/...`), inclusive no Windows, pois os scripts de build executam a compilação a partir da raiz.
   - Prefira aspas/apóstrofos ASCII (`'`, `` `` '' ``) e hífens/travessões LaTeX (`-`, `--`) para compatibilidade total inclusive no fallback sem `luaotfload`.

---

## Etapa 4 — Compilação

Execute a partir da raiz do repositório:

**Linux / macOS / WSL:**
```bash
./scripts/build.sh projects/<nome>
```

**Windows (PowerShell):**
```powershell
.\scripts\build.ps1 projects\<nome>
```

O script executa:
1. Duas passadas de `lualatex` com saída auxiliar isolada em `projects/<nome>/build/`.
2. Cópia do PDF final para `projects/<nome>/output/<nome>.pdf`.
3. Exportação de cada slide em PNG para `projects/<nome>/build/preview/slide-*.png` via `pdftoppm`.

Se houver erro de compilação, corrija `slides.tex` e recompile até sair com código `0`.

---

## Etapa 5 — Loop de Verificação Visual (Obrigatório)

Nunca entregue a apresentação sem inspecionar visualmente os PNGs gerados em `projects/<nome>/build/preview/`:

1. Abra e inspecione cada slide renderizado (`slide-1.png`, `slide-2.png`, ...).
2. Verifique o checklist visual:
   - [ ] Algum texto vazou ou encostou nas pontas inclinadas dos hexágonos?
   - [ ] Houve hifenização feia ou quebra de linha desbalanceada?
   - [ ] Alguma imagem ou gráfico ficou cortado, distorcido ou com elemento importante fora da máscara hexagonal?
   - [ ] Há sobreposição entre título, subtítulo, logos ou blocos?
   - [ ] O slide está limpo, legível e fiel ao padrão do repositório?
3. Caso encontre qualquer falha, ajuste `slides.tex` (quebra manual `\\`, síntese de texto, tamanho opcional de fonte ou deslocamento de imagem), recompile com `build.sh` / `build.ps1` e reinspecione os slides alterados.

---

## Etapa 6 — Entrega

Ao finalizar, informe ao usuário:
- O caminho clicável do PDF final (`projects/<nome>/output/<nome>.pdf`) e do fonte (`projects/<nome>/slides.tex`).
- Um resumo breve dos slides criados e dos arquétipos escolhidos.
- Eventuais imagens faltantes, sugestões de melhoria ou ajustes pendentes.
