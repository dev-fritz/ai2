---
name: image
description: >-
  Gera ou edita imagens no estilo da marca ativa (persona, produto, fundos, thumbnails) na
  ElevenLabs, com custo estimado antes. Use em /image, "gerar uma imagem" ou "foto do produto".
argument-hint: "<o que a imagem mostra e onde vai ser usada>"
model: opus
---

# /image

Pedido: $ARGUMENTS

Leia agora: `~/.claude/ai2/core/brand-context.md`, `~/.claude/ai2/core/media-pipeline.md` (seções "Ferramentas", "Modelos de partida" e "Regras de geração") e `~/.claude/ai2/core/economia.md`.

## 1. Brief (entrevista enxuta)
Carregue a marca e pergunte só o que faltar no pedido, uma pergunta por vez (`~/.claude/ai2/core/interview.md`):
- **Onde vai ser usada:** canal e proporção (4:5 feed, 9:16 story, 1:1, 16:9 thumbnail ou banner).
- **O que mostra:** a persona, o produto, uma cena ou um fundo.
- **Texto na imagem:** se o texto precisa sair exato, gere a imagem **sem texto** e componha o texto depois. Assim não sai palavra com erro e a fonte é a da marca.

Grave em `.ai/pecas/<AAAA-MM-DD>-<slug>/BRIEF.md`.

## 2. Prompt e custo (aprovação)
- Comece por um prompt parecido em `brand/prompts.md`, se houver. Escolha o modelo pela tabela do pipeline. Para um modelo novo, leia antes `creative_get_model_guide` dele.
- Com a persona: comece pelo prompt-base da ficha e conecte as imagens de `persona/refs/` como referência (`connect_from`), pelo flow da marca ou da peça.
- Rode `estimate_only` e mostre em poucas linhas o prompt resumido, o modelo, a proporção e o custo. Peça "pode gerar?".

## 3. Gerar e escolher
- **Até 2 gerações:** chame você mesmo, porque delegar custa mais token do que gerar. **Lotes maiores** vão para o `video-producer` (Baixa) com o cartão de `~/.claude/ai2/core/orchestration.md`.
- Mostre com `creative_show_flow_results`. O usuário escolhe uma variação ou pede ajuste.
- **Ajuste pontual** (trocar cor, tirar objeto, mudar expressão): use `creative_edit_image` sobre a escolhida, em vez de gerar do zero.
- **Texto composto depois:** use um nó `image-transform` (leia antes `creative_get_model_guide('eleven_image_transform')`) ou um still do HyperFrames com as fontes da marca.

## 4. Entrega
- Baixe a escolhida (`creative_get_generations` → `full_res_url` → `curl`) para `entregas/<AAAA-MM-DD>-<slug>/`.
- Anote o prompt aprovado em `brand/prompts.md` e o custo real no `CUSTOS.md` da peça.
- Responda com o caminho do arquivo e, se for para publicar, a legenda sugerida no tom da marca.
