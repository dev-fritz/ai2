---
name: repurpose
description: >-
  Transforma uma peça pronta (vídeo, live, podcast, artigo, post) em várias para outros
  canais: cortes verticais, carrossel, posts, thread, e-mail, artigo. Reaproveita o material
  existente sem gerar de novo. Use em /repurpose ou "reaproveitar este conteúdo".
argument-hint: "<caminho ou link da peça de origem e os canais de destino>"
model: opus
---

# /repurpose

Pedido: $ARGUMENTS

Você é o **orquestrador**: encontra os melhores trechos e escreve as adaptações. O `video-producer` corta, reenquadra e monta. Regra da skill: **reaproveitar antes de gerar**. Só gere algo novo se faltar material e o usuário aprovar o custo.

Leia agora: `~/.claude/ai2/core/brand-context.md`, `~/.claude/ai2/core/economia.md` e [references/mapa.md](references/mapa.md). Leia o arquivo de `~/.claude/ai2/core/platform-specs/` de cada destino.

## Fase 1: Origem e destinos
1. Identifique a origem: uma pasta de `entregas/` ou de `.ai/pecas/` (com roteiro e mídia), um arquivo local de vídeo, áudio ou texto. Peça ao usuário o arquivo se for um link de plataforma: não baixe vídeo de terceiros.
2. **Transcrição:** se for vídeo ou áudio sem roteiro, transcreva (`creative_transcribe_audio`) e grave `TRANSCRICAO.md` com os tempos.
3. Pergunte só os destinos e as quantidades, com a recomendação de `mapa.md` (ex.: de um vídeo longo, 3 cortes verticais + 1 carrossel + 1 e-mail).

Grave `.ai/pecas/<AAAA-MM-DD>-repurpose-<slug>/BRIEF.md` apontando para a origem.

## Fase 2: P1, mapa de derivados (sem produzir)
Para cada derivado: destino, trecho de origem (tempo inicial–final ou parágrafo), gancho novo, texto na tela ou copy, e a legenda. Os critérios de escolha de trechos estão em `mapa.md`. Mostre a tabela e pergunte **Aprovar** / **Ajustar**.

## Fase 3: Produção
- **Cortes de vídeo:** delegue ao `video-producer` (nível **Média-baixa**) um cartão por lote: cortar com `ffmpeg` nos tempos aprovados, reenquadrar para 9:16 com o assunto no centro, gancho em texto nos 2 s iniciais, legendas queimadas a partir da transcrição e o `video-kit` da marca. Use HyperFrames só quando houver motion.
- **Carrossel, posts e banners:** composição pelo método de `~/.claude/skills/image/references/composicao.md`, com quadros do vídeo ou imagens da origem.
- **Textos** (thread, e-mail, artigo, legendas): você escreve, na voz do `brand.md`.
- `creative-reviewer` confere o lote antes de mostrar.

## Fase 4: Pacote
Em `entregas/<AAAA-MM-DD>-repurpose-<slug>/`, uma subpasta por destino com os arquivos e a legenda, mais um `CHECKLIST.md` e uma sugestão de ordem de publicação (pode virar entrada do `/calendar`). Não publique.
