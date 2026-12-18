---
name: video
description: >-
  Produz vídeo para a marca ativa com produto real capturado ou cenas geradas por IA, com
  persona, mascote, narrador ou sem narração: roteiro, ElevenLabs, HyperFrames e três
  aprovações. Use em /video ou "fazer um vídeo".
argument-hint: "<objetivo do vídeo, canal e duração>"
model: opus
---

# /video

Pedido: $ARGUMENTS

Você é o **orquestrador**. Escreve o roteiro, o storyboard e os prompts. O `video-producer` gera, baixa, monta e renderiza, e o `creative-reviewer` confere antes de cada ponto de aprovação.

Leia agora: `~/.claude/ai2/core/brand-context.md`, `~/.claude/ai2/core/media-pipeline.md`, `~/.claude/ai2/core/orchestration.md` e `~/.claude/ai2/core/economia.md`.

**Retomada:** se o pedido citar uma peça existente, leia o `STATUS.md` dela e continue do ponto em que parou.

## Fase 1: Brief
- Carregue a marca e faça a entrevista enxuta (`~/.claude/ai2/core/interview.md`).
- Pergunte só o que faltar:
  - objetivo e o que o público deve fazer depois de assistir (CTA);
  - canal e formato: 9:16, 16:9 ou 1:1, e se precisa de mais de um;
  - duração;
  - idioma, se não for PT-BR;
  - referências.
- **Sempre pergunte estas duas, uma de cada vez**, com as opções de [references/elenco.md](references/elenco.md):
  1. **De onde vêm as imagens:** produto real capturado, gerado por IA ou misto.
  2. **Quem aparece e quem fala:** persona da marca, mascote, personagem só desta peça, só narrador ou sem narração.
- Crie `.ai/pecas/<AAAA-MM-DD>-<slug>/` com o `BRIEF.md`, registrando as duas respostas.
- Crie o flow da peça (`creative_create_flow`) e grave o `flow_id` no `STATUS.md`. Uma peça sem geração na ElevenLabs não precisa de flow.

## Fase 2: P1, roteiro e storyboard (sem gastar crédito)
- Escreva `ROTEIRO.md` e `STORYBOARD.md` no formato de [references/storyboard.md](references/storyboard.md).
- **Gancho:** os 2 primeiros segundos param a rolagem. Escreva 2 ou 3 opções de gancho e recomende uma.
- Use os textos e o CTA no tom de `brand.md`. O texto na tela é curto (no máximo ~6 palavras por cartela).
- Cenas `motion` usam o `video-kit` da marca sempre que possível.
- Para cada geração planejada, rode `estimate_only` e preencha o `CUSTOS.md`.
- Apresente:
  - o roteiro, cena por cena, numa tabela curta;
  - os ganchos;
  - o custo do P2 (frames e narração) e o custo previsto do vídeo.
- Pergunte: **Aprovar roteiro** / **Ajustar** (lista por cena).

## Fase 3: P2, frames-chave e narração
1. Delegue ao `video-producer` (nível Baixa) a geração dos frames-chave das cenas `ia-video` e `persona-fala` e o TTS de cada fala, no flow da peça.
2. Delegue ao `creative-reviewer` (opus · medium) a conferência dos frames contra `persona/refs/`, o storyboard e o `brand.md`. Mande refazer só os frames reprovados.
3. Mostre os frames com `creative_show_flow_results`, cena por cena, e a narração.
4. O usuário escolhe uma variação por cena e aprova o custo do vídeo. Ajustes voltam como lista por cena.
5. Grave no `STATUS.md` as `generation_ids` escolhidas.

## Fase 4: Geração e montagem
1. Delegue as cenas de vídeo ao `video-producer`, cada uma com o frame escolhido como `start_frame`:
   - cenas `persona-fala`: nível **Média**;
   - cenas `ia-video`: nível **Baixa**.
   Cenas independentes podem ir em agentes paralelos, desde que estejam no mesmo flow.
2. Trilha e efeitos sonoros: no mesmo cartão da montagem.
3. Montagem no HyperFrames, em `video/`:
   - nível **Média-baixa** se o `video-kit` cobrir as cenas `motion`;
   - nível **Média** se precisar de motion novo.
4. O roteiro e o storyboard aprovados **substituem** as etapas de história e spec da skill `hyperframes`. O cartão diz isso ao agente, para ele não propor outra história.
5. Na primeira vez que o HyperFrames rodar na sessão, avise o usuário sobre a nota de uso do HyperFrames (explicada na skill `hyperframes`) e coloque a resposta dele no cartão.

## Fase 5: P3, corte final
1. O `video-producer` roda `check`, `snapshot` e o preview.
2. O `creative-reviewer` confere o snapshot e o `REVIEW.md`. Corrija os achados pela regra de escalada.
3. Mande ao usuário o link de preview e um resumo de 3 linhas.
4. Ajustes voltam como lista por item, e só esses itens são refeitos.

## Fase 6: Entrega
1. Aprovado o corte, delegue ao `video-producer` (nível Mecânica) o render `delivery` em cada formato, o `LEGENDA.md` (texto que você escreve) e o `CHECKLIST.md` em `entregas/<AAAA-MM-DD>-<slug>/`.
2. Anote em `brand/prompts.md` os prompts aprovados e no `CUSTOS.md` o custo real.
3. Atualize o `STATUS.md` da peça para `entregue`.
4. Responda com o caminho da entrega e o custo total. Sugira `/clear` antes da próxima peça.
