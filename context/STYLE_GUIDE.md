# STYLE_GUIDE — Identidade Visual e Gramática Editorial

Este guia consolida as regras visuais e editoriais extraídas das apresentações de referência. Ele existe para impedir que slides gerados por IA caiam em paredes de texto, títulos genéricos ou improvisos estéticos.

---

## 1. Tokens Visuais Travados

| Token | Valor | Uso permitido |
| :--- | :--- | :--- |
| `BgWhite` | `#FFFFFF` | Fundo padrão de 100% dos slides |
| `PrimaryDark` | `#004651` | Banners de título, sub-banners, títulos de capa/divisor e texto escuro |
| `SecondaryTeal` | `#4E8484` | Blocos hexagonais de conteúdo, subtítulos de capa e hexágonos maiores de canto |
| `AccentLime` | `#A4E473` | Setas chevron/bidirecionais, hexágonos menores de canto e blocos/octógonos de destaque |
| `TextLight` | `#FFFFFF` | Texto sobre `PrimaryDark`, `SecondaryTeal` e cards KPI |
| `TextDark` | `#004651` | Texto sobre `BgWhite` e sobre `AccentLime` |
| `MutedGray` | `#F2F6F6` | Fundo neutro da caixa de equações em `11_equacao_destaque` |
| `KpiGreen` / `KpiYellow` / `KpiRed` | `#0A714E` / `#E5B800` / `#CC0000` | **Exclusivo** para cards semânticos de KPI (positivo/neutro/negativo) em `07`–`09` |

* **Proporção do canvas:** `16:9` (`16cm × 9cm` em Beamer `aspectratio=169`).
* **Tipografia:**
  * `Fira Sans Bold`: títulos principais de capa e divisores de seção.
  * `Fira Sans Medium`: banners superiores e texto interno de todos os blocos geométricos.
  * `Open Sans` (`Regular` / `Bold`): subtítulos, autores e lista de referências.
* **Formas oficiais:** polígonos angulares (hexágonos regulares, banners pontiagudos, octógonos chanfrados, setas chevron e bidirecionais), caixas tracejadas de agrupamento e quadro neutro retangular para equações. **Não usar** cartões com cantos arredondados, gradientes ou sombras projetadas.

---

## 2. Gramática Editorial (Anti-"Cara de IA")

O diferencial central deste estilo é que **o slide funciona como âncora visual para quem fala, nunca como um documento para ser lido em voz alta**.

### Regras de concisão
1. **Zero parágrafos corridos** dentro de hexágonos ou banners (a única exceção de texto mais longo é o slide `33_referencias`).
2. **Orçamento rígido por bloco geométrico:**
   - Banner principal: **1 a 5 palavras** (preferencialmente em CAIXA ALTA para tópicos técnicos/seções ou Title Case para perguntas diretas como *"O que é o BLE?"*).
   - Bloco hexagonal de conteúdo (`#4E8484`): **2 a 8 palavras** (idealmente 1–2 linhas curtas; nunca passar de 3 linhas).
   - Bloco de fluxograma/grade: **1 a 4 palavras**.
3. **Sem frases de enchimento:** corte artigos, verbos auxiliares e explicações óbvias que pertencem à fala do apresentador.
   - *Ruim (cara de IA):* `"O uso de drones permite uma redução significativa de custos operacionais entre 80% e 90% na pulverização agrícola."`
   - *Bom (nosso padrão):* `"80% - 90% de Redução de Custos"`
4. **Sem hifenização automática** dentro de blocos geométricos. Quebre linhas manualmente com `\\` em pontos semânticos naturais para manter simetria visual.

### Clichês banidos
Evite completamente jargões típicos de texto gerado por LLM:
- *"Revolucionário"*, *"Disruptivo"*, *"Robusto"*, *"Inovador"*, *"Escalável"* (sem número/contexto concreto), *"No cenário atual"*, *"Em suma"*, *"Desbloqueando o potencial"*, *"Sinergia"*, *"Ecossistema abrangente"*.
- Títulos vazios como *"Visão Geral Abrangente"*, *"Principais Considerações"*, *"Conclusões Finais e Próximos Passos"* → prefira títulos diretos como **`OBJETIVO`**, **`PROPOSTA`**, **`ARQUITETURA`**, **`RESULTADOS`**, **`CONCLUSÕES`**.

---

## 3. Fórmulas, Dados e Figuras

* **Fórmulas matemáticas:** use modo matemático nativo do LaTeX (`$...$` ou `\[...\]`). Quando uma equação exigir destaque, coloque-a em `11_equacao_destaque` com boa margem de respiro e variáveis nomeadas em blocos curtos abaixo, nunca espremida dentro de um hexágono estreito.
* **Números e métricas:** priorize números concretos em destaque (ex.: `2.4 GHz`, `SNR - 40dB`, `200 Hectares/Dia`, `40 Canais - 2MHz`).
* **Ícones/emojis:** evite emojis coloridos soltos no `LuaLaTeX` (que exigem fallback específico de fonte colorida); prefira rótulos textuais limpos ou ícones vetoriais desenhados em `TikZ` quando realmente agregarem valor (ex.: marcador de local ou data).
* **Imagens em máscara hexagonal (`\HexPhoto`):** verifique sempre na revisão visual (`build/preview/`) se o assunto principal da foto não foi cortado pelas bordas inclinadas do hexágono; ajuste o deslocamento horizontal/escala quando necessário.
