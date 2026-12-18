# CATALOG — Catálogo Oficial de Templates de Slide

Este catálogo registra todos os **33 templates oficiais** (com **39 variações visuais**) implementados em `theme/slide_theme.sty` e exemplificados em `templates/`. Ao montar uma apresentação, selecione o template cuja geometria e quantidade de slots correspondam exatamente à estrutura lógica da ideia do slide.

---

## Visão Rápida de Seleção

### Grupo A — Abertura, Estrutura e Fechamento
| Template | Macro / Ambiente | Quando escolher |
| :--- | :--- | :--- |
| `01_capa_um_logo` | `\SlideCapa` | Capa padrão com 1 logo institucional centralizado (ex.: brasão UFES) |
| `02_capa_dois_logos` | `\SlideCapaDoisLogos` | Capa com 2 logos lado a lado (ex.: UFES horizontal + LAB-AIR) |
| `03_divisor_secao` | `\SlideDivisor` | Mudança de capítulo/seção durante a apresentação |
| `04_encerramento` | `\SlideEncerramento` / `\SlideEncerramentoDoisLogos` | Slide final *"Obrigado Pela Atenção!"* com 1 ou 2 logos |

### Grupo B — Gráficos, Figuras Técnicas e Equações
| Template | Macro / Ambiente | Quando escolher |
| :--- | :--- | :--- |
| `05_figura_pura` | `\SlideFigura` | Gráfico/diagrama/print em tela cheia (0 destaques embaixo) |
| `06_figura_subtitulo` | `\SlideFiguraSubtitulo` | Gráfico + rótulo hexagonal de condição/parâmetro (ex.: `SNR - 40dB`) |
| `07_figura_um_destaque` | `\SlideFiguraUmDestaque` | Gráfico central + 1 takeaway largo na base |
| `08_figura_dois_destaques` | `\SlideFiguraDoisDestaques` | Gráfico central + 2 conclusões/métricas lado a lado na base |
| `09_figura_tres_destaques` | `\SlideFiguraTresDestaques` | Gráfico central + 3 destaques na base (padrão ou semáforo KPI) |
| `10_duas_figuras_lado_a_lado` | `\SlideDuasFiguras` | Comparar 2 gráficos/diagramas lado a lado com rótulos individuais |
| `11_equacao_destaque` | `SlideEquacao` | Destacar 1 ou 2 equações LaTeX + 2 ou 3 blocos explicando variáveis |

### Grupo C — Mídia + Blocos de Síntese
| Template | Macro / Ambiente | Quando escolher |
| :--- | :--- | :--- |
| `12_foto_hex_dois_blocos` | `\SlideFotoHexDoisBlocos` | Banner + 2 blocos à esquerda + 1 foto em máscara hexagonal à direita |
| `13_foto_hex_tres_blocos` | `\SlideFotoHexTresBlocos` | Banner + 3 blocos à esquerda + 1 foto em máscara hexagonal à direita |
| `14_duas_fotos_hex_tres_blocos` | `\SlideDuasFotosHexTresBlocos` | Banner + 3 blocos à esquerda + 2 fotos hexagonais escalonadas à direita |
| `15_galeria_tres_fotos_hex` | `\SlideGaleriaTresHex` | Vitrine visual com 3 fotos em máscaras hexagonais lado a lado |
| `16_duas_fotos_empilhadas_blocos` | `\SlideDuasFotosBlocos` / `\SlideDuasFotosTresBlocos` | 2 ou 3 blocos à esquerda + 2 fotos retangulares empilhadas (eventos/visitas) |
| `17_destaque_duas_fotos` | `\SlideDestaqueDuasFotos` | Banner + sub-banner verde-lima + 1 foto horizontal + 1 foto vertical |
| `18_inspecao_evidencia` | `\SlideInspecaoUmItem` / `\SlideInspecaoDoisItens` | Foto vertical de evidência + 1 ou 2 pares (norma/tag + octógono lima) + rodapé |

### Grupo D — Síntese Conceitual, Pilares e Listas Estruturadas
| Template | Macro / Ambiente | Quando escolher |
| :--- | :--- | :--- |
| `19_tres_blocos_piramide` | `\SlidePiramideTres` | 3 conclusões ou tópicos de impacto dispostos em triângulo (1 topo + 2 base) |
| `20_quatro_blocos_grade` | `\SlideGradeQuatro` | 4 aplicações, tendências ou propriedades em grade 2×2 |
| `21_arvore_dois_ramos` | `\SlideArvoreDoisRamos` / `\SlideArvoreSubbanner` | Decomposição vertical em 2 frentes com chevrons para baixo (com ou sem sub-bloco) |
| `22_definicao_e_camadas` | `\SlideDefinicaoCamadas` | Definição ampla seguida de 3 camadas/níveis empilhados |
| `23_tres_pilares_horizontais` | `\SlideTresPilares` | 3 pilares/categorias em colunas (título escuro + chevron + octógono explicativo) |

### Grupo E — Comparativos e Matrizes
| Template | Macro / Ambiente | Quando escolher |
| :--- | :--- | :--- |
| `24_comparativo_duas_colunas` | `SlideComparativoDuasColunas` | Comparar 2 abordagens ou escopos em 2, 3 ou 4 linhas paralelas |
| `25_comparativo_matriz_criterios` | `SlideComparativoCriterios` | Comparar A vs. B com coluna central explícita de critérios (3 ou 4 linhas) |
| `26_timeline_seis_colunas` | `SlideTimelineSeisColunas` | Evolução cronológica ou matriz de 6 gerações/fases × 3 atributos |

### Grupo F — Fluxogramas e Arquiteturas
| Template | Macro / Ambiente | Quando escolher |
| :--- | :--- | :--- |
| `27_fluxo_linear_tres_etapas` | `\SlideFluxoTresEtapas` / `\SlideFluxoTresAgrupado` | Pipeline linear de 3 etapas (simples ou agrupando etapas 2–3 em caixa tracejada) |
| `28_fluxo_linear_quatro_etapas` | `\SlideFluxoQuatroEtapas` | Pipeline sequencial de 4 estágios conectados por chevrons |
| `29_fluxo_serpentina_nove_etapas` | `SlideFluxoSerpentina` | Diagrama de blocos completo com 9 etapas em S (3 linhas × 3 colunas) |
| `30_arquitetura_tres_nos` | `\SlideArquiteturaTresNos` | Arquitetura física/hardware de 3 nós com imagens, setas bidirecionais e protocolos |

### Grupo G — Destaque Central, QR Code e Referências
| Template | Macro / Ambiente | Quando escolher |
| :--- | :--- | :--- |
| `31_destaque_url_obs` | `\SlideDestaqueObs` | Destacar um IP, URL ou métrica gigante no centro + bloco `OBS:` embaixo |
| `32_qrcode_repositorio` | `\SlideQrCode` | Compartilhar QR Code centralizado de repositório, formulário ou artigo |
| `33_referencias` | `SlideReferencias` | Listar referências bibliográficas (ABNT/IEEE) em bullets limpos |

---

## Detalhamento dos Templates

### Grupo A — Abertura, Estrutura e Fechamento

#### `01_capa_um_logo` (`templates/01_capa_um_logo.tex`)
* **Propósito:** Capa institucional padrão com moldura geométrica nos 4 cantos e 1 logo centralizado.
* **Macro:** `\SlideCapa{Titulo}{Subtitulo}{Autores}[caminho_logo]`
* **Quando usar:** Abertura de apresentações acadêmicas ou técnicas com 1 logo principal (`theme/media/logo-ufes.png`).
* **Quando evitar:** Quando houver 2 instituições/laboratórios para destacar (use `02_capa_dois_logos`).
* **Orçamento:** Título até 6 palavras (1–2 linhas); subtítulo até 10 palavras.

#### `02_capa_dois_logos` (`templates/02_capa_dois_logos.tex`)
* **Propósito:** Capa com 2 logos institucionais equilibrados lado a lado no rodapé.
* **Macro:** `\SlideCapaDoisLogos{Titulo}{Subtitulo}{Autores}[logo_esq][logo_dir]`
* **Quando usar:** Projetos ligados a universidade + laboratório/parceiro (ex.: `logo-ufes-horizontal.png` + `logo-labair.png`).
* **Quando evitar:** Quando só existir 1 logo.
* **Orçamento:** Título até 8 palavras (quebrar com `\\` em 2 linhas se necessário); subtítulo até 10 palavras.

#### `03_divisor_secao` (`templates/03_divisor_secao.tex`)
* **Propósito:** Separar grandes blocos do roteiro mantendo contexto do título da apresentação no topo.
* **Macro:** `\SlideDivisor{TituloPres}{SubtituloPres}{NomeSecao}[caminho_logo]`
* **Quando usar:** Transição entre capítulos (ex.: *Introdução*, *Modelagem*, *Simulação*, *Resultados*).
* **Quando evitar:** Decks curtos (< 6 slides) onde um divisor quebraria o ritmo.
* **Orçamento:** Nome da seção de 1 a 4 palavras.

#### `04_encerramento` (`templates/04_encerramento.tex`)
* **Propósito:** Fechar a apresentação mantendo título, agradecimento central, autores e 1 ou 2 logos.
* **Macros:** `\SlideEncerramento{Titulo}{Subtitulo}{Mensagem}{Autores}[logo]` e `\SlideEncerramentoDoisLogos{Titulo}{Subtitulo}{Mensagem}{Autores}[logo1][logo2]`
* **Quando usar:** Último slide de todo deck.
* **Orçamento:** Mensagem curta de 2–4 palavras (ex.: `Obrigado Pela\\Atenção!`).

---

### Grupo B — Gráficos, Figuras Técnicas e Equações

#### `05_figura_pura` (`templates/05_figura_pura.tex`)
* **Propósito:** Dar área máxima a um gráfico, plot MATLAB/Python, diagrama complexo ou captura de tela.
* **Macro:** `\SlideFigura{Titulo}{caminho_imagem}`
* **Quando usar:** A figura já comunica tudo sozinha ou exige máxima nitidez nos eixos/rótulos.
* **Quando evitar:** Quando a audiência precisar de 1 a 3 takeaways escritos embaixo do gráfico (use `07`–`09`).
* **Orçamento:** Banner de 1 a 5 palavras.

#### `06_figura_subtitulo` (`templates/06_figura_subtitulo.tex`)
* **Propósito:** Exibir gráfico/figura acompanhado de uma condição experimental ou parâmetro em destaque logo abaixo do título.
* **Macro:** `\SlideFiguraSubtitulo{Titulo}{Parametro}{caminho_imagem}`
* **Quando usar:** Séries de experimentos variando um parâmetro (ex.: `DIAGRAMA DE OLHO` + `SNR - 22dB` / `SNR - 40dB`).
* **Orçamento:** Banner de 1–4 palavras; parâmetro de 1–4 palavras.

#### `07_figura_um_destaque` (`templates/07_figura_um_destaque.tex`)
* **Propósito:** Combinar um gráfico/figura com 1 frase-síntese única de conclusão na base.
* **Macro:** `\SlideFiguraUmDestaque{Titulo}{caminho_imagem}{Destaque}[Cor]`
* **Quando usar:** Quando existe uma única conclusão principal que o público deve levar daquele gráfico.
* **Orçamento:** Banner até 5 palavras (1 linha); destaque até 12 palavras (1–2 linhas).

#### `08_figura_dois_destaques` (`templates/08_figura_dois_destaques.tex`)
* **Propósito:** Combinar gráfico/figura com 2 destaques ou métricas paralelas na base.
* **Macro:** `\SlideFiguraDoisDestaques{Titulo}{img}{Dest1}{Dest2}[Cor1][Cor2]`
* **Quando usar:** Dois achados complementares ou contraste de duas regiões da curva.
* **Orçamento:** 3 a 8 palavras por bloco inferior (máx. 2 linhas).

#### `09_figura_tres_destaques` (`templates/09_figura_tres_destaques.tex`)
* **Propósito:** Combinar diagrama/gráfico com 3 pilares ou KPIs na base (incluindo variante semântica `KpiGreen`/`KpiYellow`/`KpiRed`).
* **Macro:** `\SlideFiguraTresDestaques{Titulo}{img}{H1}{H2}{H3}[C1][C2][C3]`
* **Quando usar:** Diagramas de arquitetura com 3 benefícios (ex.: *MEC*, *Network Slicing*, *DDS*) ou gráficos de pesquisa com resultados positivo/neutro/negativo.
* **Orçamento:** 2 a 6 palavras por bloco inferior (máx. 2 linhas).

#### `10_duas_figuras_lado_a_lado` (`templates/10_duas_figuras_lado_a_lado.tex`)
* **Propósito:** Comparar dois gráficos, cenários ou capturas simultaneamente na mesma tela.
* **Macro:** `\SlideDuasFiguras{Titulo}{Rotulo1}{Img1}{Rotulo2}{Img2}`
* **Quando usar:** Antes vs. Depois, Simulação vs. Real, Parâmetro A vs. Parâmetro B.
* **Quando evitar:** Plots muito largos com texto minúsculo que ficariam ilegíveis em meia largura (divida em dois slides `06_figura_subtitulo`).
* **Orçamento:** Rótulos de 1–4 palavras cada.

#### `11_equacao_destaque` (`templates/11_equacao_destaque.tex`)
* **Propósito:** Apresentar formulação matemática em LaTeX com destaque limpo e blocos inferiores explicando termos/variáveis.
* **Ambiente:** `\begin{SlideEquacao}{Titulo}{Nota1}{Nota2}[Nota3 opcional] ... \end{SlideEquacao}`
* **Quando usar:** Deduções, leis de controle, equações de modulação ou funções de custo.
* **Quando evitar:** Nunca despeje paredes de álgebra; limite a 1–2 equações centrais por slide.
* **Orçamento:** 2 ou 3 notas inferiores de 2–6 palavras cada.

---

### Grupo C — Mídia + Blocos de Síntese

#### `12_foto_hex_dois_blocos` (`templates/12_foto_hex_dois_blocos.tex`)
* **Propósito:** Slide clássico de aplicação/conceito com foto em máscara hexagonal grande e 2 pontos-chave.
* **Macro:** `\SlideFotoHexDoisBlocos{Titulo}{B1}{B2}{img}[altura_cm][xshift_cm]`
* **Quando usar:** Estudo de caso, aplicação de tecnologia ou tópico com 2 ideias centrais e 1 foto forte.
* **Orçamento:** Banner 1–4 palavras (1–2 linhas); cada bloco 2–7 palavras (máx. 2 linhas).

#### `13_foto_hex_tres_blocos` (`templates/13_foto_hex_tres_blocos.tex`)
* **Propósito:** Mesmo padrão do `12`, mas acomodando 3 blocos empilhados à esquerda.
* **Macro:** `\SlideFotoHexTresBlocos{Titulo}{B1}{B2}{B3}{img}[altura_cm][xshift_cm]`
* **Quando usar:** Explicar um conceito em 3 atributos rápidos acompanhados de imagem ilustrativa.
* **Orçamento:** Cada bloco 2–6 palavras (máx. 2 linhas).

#### `14_duas_fotos_hex_tres_blocos` (`templates/14_duas_fotos_hex_tres_blocos.tex`)
* **Propósito:** Combinar 3 pontos-chave à esquerda com 2 fotos hexagonais escalonadas à direita.
* **Macro:** `\SlideDuasFotosHexTresBlocos{Titulo}{B1}{B2}{B3}{ImgTop}{ImgBot}[h1][h2]`
* **Quando usar:** Quando o tema tem 2 cenas complementares (ex.: operador + robô em *Cirurgias Remotas*, ou cidade + hospital em *Áreas de Interesse*).
* **Orçamento:** Cada bloco 2–5 palavras.

#### `15_galeria_tres_fotos_hex` (`templates/15_galeria_tres_fotos_hex.tex`)
* **Propósito:** Vitrine visual de 3 fotos recortadas em hexágonos lado a lado sob um banner largo.
* **Macro:** `\SlideGaleriaTresHex{Titulo}{Img1}{Img2}{Img3}[altura_cm]`
* **Quando usar:** Mostrar 3 etapas visuais, 3 ângulos de um protótipo ou registro fotográfico sem texto extra.
* **Orçamento:** Apenas o banner (1–4 palavras).

#### `16_duas_fotos_empilhadas_blocos` (`templates/16_duas_fotos_empilhadas_blocos.tex`)
* **Propósito:** Registros de atividades/eventos/experimentos com 2 fotos retangulares à direita e 2 ou 3 blocos informativos à esquerda.
* **Macros:** `\SlideDuasFotosBlocos{Titulo}{B1}{B2}{ImgTop}{ImgBot}` e `\SlideDuasFotosTresBlocos{Titulo}{B1}{B2}{B3}{ImgTop}{ImgBot}`
* **Quando usar:** Relatos de visitas, oficinas, testes de campo onde cortar a foto em hexágono perderia pessoas/detalhes nos cantos.
* **Orçamento:** 2–7 palavras por bloco.

#### `17_destaque_duas_fotos` (`templates/17_destaque_duas_fotos.tex`)
* **Propósito:** Destaque visual com título escuro + faixa de destaque verde-lima + foto horizontal à esquerda e foto vertical à direita.
* **Macro:** `\SlideDestaqueDuasFotos{Titulo}{SubtituloLima}{FotoEsq}{FotoDir}`
* **Quando usar:** Histórias de impacto, destaque de pessoa/protótipo/evento especial.
* **Orçamento:** Banner 1–4 palavras; sub-banner verde-lima 2–6 palavras.

#### `18_inspecao_evidencia` (`templates/18_inspecao_evidencia.tex`)
* **Propósito:** Análise de evidência fotográfica vertical (ex.: auditoria, segurança do trabalho, inspeção técnica) com classificação e observação em octógono verde-lima + tag de local no rodapé.
* **Macros:** `\SlideInspecaoUmItem{Titulo}{Foto}{Tag}{Desc}{Rodape}` e `\SlideInspecaoDoisItens{Titulo}{Foto}{Tag1}{Desc1}{Tag2}{Desc2}{Rodape}`
* **Quando usar:** Apresentar foto vertical de problema/achado à esquerda e 1 ou 2 classificações técnicas à direita.
* **Orçamento:** Tag 2–4 palavras; descrição no octógono até 10 palavras; rodapé 1–4 palavras.

---

### Grupo D — Síntese Conceitual, Pilares e Listas Estruturadas

#### `19_tres_blocos_piramide` (`templates/19_tres_blocos_piramide.tex`)
* **Propósito:** Destacar exatamente 3 mensagens-chave com forte presença visual em triângulo.
* **Macro:** `\SlidePiramideTres{Titulo}{Topo}{BaseEsq}{BaseDir}`
* **Quando usar:** Conclusões, 3 motivações principais ou 3 diferenciais sem foto.
* **Orçamento:** 2–5 palavras por hexágono.

#### `20_quatro_blocos_grade` (`templates/20_quatro_blocos_grade.tex`)
* **Propósito:** Organizar 4 tópicos de mesmo peso em grade simétrica 2×2.
* **Macro:** `\SlideGradeQuatro{Titulo}{B1}{B2}{B3}{B4}`
* **Quando usar:** Tendências, casos de uso futuros, 4 funcionalidades ou 4 resultados paralelos.
* **Orçamento:** 2–6 palavras por bloco.

#### `21_arvore_dois_ramos` (`templates/21_arvore_dois_ramos.tex`)
* **Propósito:** Desdobrar uma ideia principal (ou objetivo intermediário) em 2 ramificações via chevrons verdes para baixo.
* **Macros:** `\SlideArvoreDoisRamos{Titulo}{Esq}{Dir}` e `\SlideArvoreSubbanner{Titulo}{SubBloco}{Esq}{Dir}`
* **Quando usar:** Objetivos que se dividem em 2 frentes ou definição que leva a 2 consequências.
* **Orçamento:** Sub-bloco até 8 palavras; ramos 1–5 palavras cada.

#### `22_definicao_e_camadas` (`templates/22_definicao_e_camadas.tex`)
* **Propósito:** Apresentar uma definição curta seguida de 3 camadas ou níveis hierárquicos empilhados.
* **Macro:** `\SlideDefinicaoCamadas{Titulo}{Definicao}{Subtitulo}{C1}{C2}{C3}`
* **Quando usar:** Arquiteturas em camadas (ex.: IoT Percepção/Rede/Aplicação), pilhas de software ou hierarquias de controle.
* **Orçamento:** Definição até 14 palavras; cada camada 1 título curto + 1 linha de até 8 palavras.

#### `23_tres_pilares_horizontais` (`templates/23_tres_pilares_horizontais.tex`)
* **Propósito:** Comparar ou explicar 3 pilares em colunas com título escuro, chevron e bloco explicativo em octógono.
* **Macro:** `\SlideTresPilares{Titulo}{H1}{B1}{H2}{B2}{H3}{B3}`
* **Quando usar:** 3 pilares técnicos (ex.: *eMBB / URLLC / mMTC*) quando cada pilar pede uma frase curta explicativa (mais texto do que cabe em `19_tres_blocos_piramide`).
* **Orçamento:** Títulos de 1–3 palavras; blocos explicativos de 5–12 palavras.

---

### Grupo E — Comparativos e Matrizes

#### `24_comparativo_duas_colunas` (`templates/24_comparativo_duas_colunas.tex`)
* **Propósito:** Contrastar duas categorias lado a lado em 2, 3 ou 4 linhas paralelas.
* **Ambiente:** `\begin{SlideComparativoDuasColunas}{Titulo}{ColA}{ColB}[num_linhas]` com `\CompRow{i}{Esq}{Dir}`
* **Quando usar:** *MQTT x CoAP*, *Escopo: Abordados x Não Abordados*, *Prós x Contras*.
* **Orçamento:** Cabeçalhos 1–5 palavras; células até 9 palavras (máx. 2 linhas).

#### `25_comparativo_matriz_criterios` (`templates/25_comparativo_matriz_criterios.tex`)
* **Propósito:** Comparar A vs. B com coluna central escura nomeando explicitamente cada critério avaliado.
* **Ambiente:** `\begin{SlideComparativoCriterios}{Titulo}{ColA}{ColB}[num_linhas]` com `\CritRow{i}{ValA}{Criterio}{ValB}`
* **Quando usar:** Especificações técnicas paralelas (ex.: *Bluetooth x BLE* por *Frequência*, *Divisão*, *Detecção*).
* **Orçamento:** 1–4 palavras por célula e critério.

#### `26_timeline_seis_colunas` (`templates/26_timeline_seis_colunas.tex`)
* **Propósito:** Matriz cronológica de 6 colunas conectadas por chevrons no topo e 3 linhas de atributos abaixo.
* **Ambiente:** `\begin{SlideTimelineSeisColunas}{Titulo}{Subtitulo}` com `\TimelineCol{1..6}{Topo}{L2}{L3}{L4}`
* **Quando usar:** Evolução histórica em 6 marcos/gerações (ex.: `1G → 6G`) ou roadmap em 6 fases.
* **Orçamento:** **1 a 3 palavras curtas** por célula (evitar palavras longas > 13 caracteres sem quebra).

---

### Grupo F — Fluxogramas e Arquiteturas

#### `27_fluxo_linear_tres_etapas` (`templates/27_fluxo_linear_tres_etapas.tex`)
* **Propósito:** Pipeline sequencial de 3 blocos ligados por chevrons, com opção de agrupar os blocos 2–3 em caixa tracejada nomeada abaixo.
* **Macros:** `\SlideFluxoTresEtapas{Titulo}{S1}{S2}{S3}` e `\SlideFluxoTresAgrupado{Titulo}{S1}{S2}{S3}{RotuloGrupo}`
* **Quando usar:** Cadeias simples entrada → processamento → saída (ex.: *Modulação GFSK*, *Pipeline de controle*).
* **Orçamento:** 1–4 palavras por bloco.

#### `28_fluxo_linear_quatro_etapas` (`templates/28_fluxo_linear_quatro_etapas.tex`)
* **Propósito:** Pipeline linear direto de 4 estágios.
* **Macro:** `\SlideFluxoQuatroEtapas{Titulo}{S1}{S2}{S3}{S4}`
* **Quando usar:** Metodologias ou fluxos de trabalho em 4 passos sequenciais.
* **Orçamento:** 1–3 palavras por bloco.

#### `29_fluxo_serpentina_nove_etapas` (`templates/29_fluxo_serpentina_nove_etapas.tex`)
* **Propósito:** Diagrama completo de 9 blocos em serpentina (linha 1 →, desce, linha 2 ←, desce, linha 3 →).
* **Ambiente:** `\begin{SlideFluxoSerpentina}{Titulo}` com `\SerpRowOne`, `\SerpRowTwo`, `\SerpRowThree`
* **Quando usar:** Cadeias de transmissão/recepção, pipelines completos de DSP/ML ou processos com 7–9 estágios.
* **Orçamento:** 1–3 palavras por bloco. *(Atenção: em `\SerpRowTwo{esq}{meio}{dir}`, os argumentos seguem a ordem visual esquerda→direita, enquanto os chevrons apontam da direita para a esquerda.)*

#### `30_arquitetura_tres_nos` (`templates/30_arquitetura_tres_nos.tex`)
* **Propósito:** Mostrar 3 dispositivos/módulos físicos com imagem central, rótulo acima, setas bidirecionais verdes e protocolo de comunicação abaixo.
* **Macro:** `\SlideArquiteturaTresNos{Titulo}{N1}{Img1}{N2}{Img2}{N3}{Img3}{Link12}{Link23}`
* **Quando usar:** Arquiteturas embarcadas/IoT (ex.: *Bangle.JS ↔ ESP32 ↔ Roteador* via *BLE / WiFi*).
* **Orçamento:** Nomes e protocolos de 1–2 palavras.

---

### Grupo G — Destaque Central, QR Code e Referências

#### `31_destaque_url_obs` (`templates/31_destaque_url_obs.tex`)
* **Propósito:** Dar foco absoluto a um endereço, comando, IP ou número principal no centro da tela com uma observação prática abaixo.
* **Macro:** `\SlideDestaqueObs{Titulo}{DestaqueCentral}{TextoObs}`
* **Quando usar:** Instruções de acesso em demonstrações ao vivo ou KPI único de alto impacto com ressalva.
* **Orçamento:** Destaque 1–4 palavras/linhas; `OBS:` até 12 palavras (máx. 3 linhas).

#### `32_qrcode_repositorio` (`templates/32_qrcode_repositorio.tex`)
* **Propósito:** Exibir um QR Code legível no centro da tela com título acima e URL abaixo.
* **Macro:** `\SlideQrCode{Titulo}{CaminhoQR}{URL}`
* **Quando usar:** Compartilhar GitHub, formulário de feedback, artigo ou site ao final da apresentação.
* **Orçamento:** Título 1–3 palavras; URL curta em 1 linha.

#### `33_referencias` (`templates/33_referencias.tex`)
* **Propósito:** Listar referências bibliográficas formais (ABNT/IEEE) de forma limpa e legível.
* **Ambiente:** `\begin{SlideReferencias}[Titulo] \item ... \end{SlideReferencias}`
* **Quando usar:** Penúltimo slide do deck.
* **Orçamento:** 3 a 6 referências por slide (se houver mais, divida em dois slides).

---

## Diretrizes para Criação e Registro de Novos Templates

Sempre que o usuário solicitar um novo modelo de slide com características específicas (ou aprovar a criação de um novo arquétipo surgido durante um projeto), siga rigorosamente este protocolo para manter o Design System coeso e rastreável:

### 1. Critério de criação (quando criar vs. reutilizar)
* **Reutilize ou adicione uma variante** quando a intenção comunicativa já existir no catálogo e mudar apenas um detalhe (ex.: cor ou número de linhas).
* **Crie um novo template** quando o padrão visual/estrutural for genuinamente novo e reutilizável em projetos futuros (ex.: matriz 2×2 com eixos, slide de código + saída, tabela numérica estilizada).

### 2. Conformidade obrigatória com o Design System
Todo novo template **deve** respeitar integralmente [STYLE_GUIDE.md](STYLE_GUIDE.md):
* Usar **apenas** os tokens de cor travados (`PrimaryDark`, `SecondaryTeal`, `AccentLime`, `BgWhite`, `TextDark`, `TextLight`, `MutedGray` — e `KpiGreen`/`KpiYellow`/`KpiRed` somente em indicadores semânticos).
* Usar **apenas** as fontes do tema (`\FiraBold`, `\FiraMedium`, `\FiraRegular`, `\OpenSans`) e as primitivas geométricas de `theme/slide_theme.sty` (`\HexBanner`, `\HexCard`, `\OctagonCard`, `\HexPhoto`, `\HexChevron`, `\DoubleArrow`, `\DashedGroup`, `\FitImage`), mantendo o vocabulário angular (sem bordas arredondadas genéricas, gradientes ou sombras).
* Garantir `\lefthyphenmin=62\righthyphenmin=62` (zero hifenização automática) e orçamento explícito de palavras.

### 3. Passo a passo de implementação e registro
1. **Implementar a macro ou ambiente em `theme/slide_theme.sty`:**
   * Crie um comando/ambiente semântico no padrão `\Slide<NomeDescritivo>` (usando `+b` no `xparse` caso seja ambiente envolvendo `\begin{frame}`).
   * Documente acima da macro a assinatura de cada parâmetro (`#1`, `#2`, ...).
2. **Criar o exemplo compilável em `templates/`:**
   * Salve como `templates/<NN>_<slug>.tex` seguindo a numeração sequencial (`34_...`, `35_...`).
   * O arquivo deve compilar sozinho usando apenas recursos de `theme/` e `templates/demo/`.
3. **Registrar o propósito neste `context/CATALOG.md` (em dois lugares):**
   * Adicione uma nova linha na tabela **Visão Rápida de Seleção** do grupo correspondente.
   * Adicione uma entrada completa em **Detalhamento dos Templates** com: **Propósito**, **Macro / Ambiente**, **Quando usar**, **Quando evitar** e **Orçamento**.
4. **Validação visual obrigatória:**
   * Compile um slide de teste com o novo template, exporte o PNG via `pdftoppm` e inspecione visualmente antes de usá-lo em projetos finais (conferindo alinhamento, margens, proporções e legibilidade).
