---
name: youtube
description: >-
  Vídeo longo para YouTube com a marca ativa: tema, título, thumbnail, roteiro com retenção e
  capítulos, descrição, legendas .srt e pacote de publicação. Produz pelo motor /video. Use em
  /youtube ou "vídeo para o YouTube".
argument-hint: "<tema do vídeo e duração aproximada>"
model: opus
---

# /youtube

Pedido: $ARGUMENTS

Você é o **orquestrador** e roteirista. Título, thumbnail (conceito e texto), roteiro e descrição são seus. A produção segue o motor `/video`; a thumbnail, o método de composição da `/image`.

Leia agora: `~/.claude/ai2/core/interview.md`, `~/.claude/ai2/core/brand-context.md`, `~/.claude/ai2/core/economia.md`, `~/.claude/ai2/core/platform-specs/youtube.md` e [references/oficio.md](references/oficio.md).

## Fase 1: Brief
Uma pergunta por vez, só o que faltar:
1. **Tema e promessa:** o que a pessoa ganha assistindo até o fim.
2. **Formato:** tutorial, review, lista, história/bastidor, ensaio (tabela de `oficio.md`).
3. **Duração** (padrão: 8–12 min).
4. As duas perguntas de `~/.claude/skills/video/references/elenco.md`: origem das imagens e elenco. Num vídeo longo de IA, o custo cresce rápido: recomende captura real, narração e motion antes de muitas cenas geradas.
5. **Shorts derivados:** sim ou não (recomendado: 2–3, feitos depois com `/repurpose`).

Grave `.ai/pecas/<AAAA-MM-DD>-<slug>/BRIEF.md`.

## Fase 2: P1, embalagem e roteiro (sem gastar crédito)
1. **Embalagem antes do roteiro:** 3 pares título + conceito de thumbnail (texto curto e imagem). Recomende um. Se a embalagem não for boa, o tema muda antes de escrever.
2. **Roteiro** no formato de `~/.claude/skills/video/references/storyboard.md`, seguindo a estrutura de retenção de `oficio.md`, com os capítulos marcados.
3. **Descrição** com as 2 primeiras linhas fortes, os capítulos com tempo estimado e os links.
4. Custo estimado (`estimate_only`) das gerações previstas.
Mostre tudo junto e pergunte **Aprovar** / **Ajustar**.

## Fase 3: Produção
- **Vídeo:** leia `~/.claude/skills/video/SKILL.md` e siga as fases 3 a 6, em 16:9 1920×1080, com espaço livre para a tela final nos últimos 20 s.
- **Thumbnail:** imagem base pela `/image` (sem texto) ou um quadro real do vídeo, com o texto composto pelo método de `~/.claude/skills/image/references/composicao.md`, em 1280×720. Faça as 2 melhores variações para teste A/B.
- **Legendas:** gere o `.srt` a partir da narração final (`creative_transcribe_audio` no áudio do vídeo, ou o texto do roteiro com os tempos da montagem).
- Ajuste os tempos dos capítulos pelo vídeo final.

## Fase 4: Pacote
Em `entregas/<AAAA-MM-DD>-<slug>/`: o vídeo, `thumb-a.png` e `thumb-b.png`, `legendas.srt`, `YOUTUBE.md` (títulos, descrição com capítulos, tags) e `CHECKLIST.md` (o geral mais o de `youtube.md`). Não publique. Se o usuário quiser Shorts, sugira `/repurpose` com esta pasta.
