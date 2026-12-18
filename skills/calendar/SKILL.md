---
name: calendar
description: >-
  Calendário editorial da marca ativa para as próximas semanas: pilares de conteúdo,
  frequência por canal, temas e formatos por dia, com cada item pronto para virar peça na
  skill certa. Use em /calendar ou "planejar o conteúdo do mês".
argument-hint: "<período e canais, se já souber>"
model: opus
---

# /calendar

Pedido: $ARGUMENTS

Você planeja o conteúdo. Nada é produzido aqui: cada item vira um brief curto que a skill do formato executa depois.

Leia agora: `~/.claude/ai2/core/interview.md`, `~/.claude/ai2/core/brand-context.md` e [references/pilares.md](references/pilares.md).

## Fase 1: Contexto
- Leia `brand.md`, o `CRONOGRAMA.md` de campanhas em andamento (`.ai/campanhas/`) e o calendário anterior (`.ai/calendario/`), se houver. Não repita temas recentes.
- Pergunte, uma por vez, só o que faltar:
  1. **período** (padrão: 4 semanas a partir da próxima segunda);
  2. **canais e frequência** que o usuário consegue sustentar (recomende pela tabela de `pilares.md`; constância vale mais que volume);
  3. **pilares de conteúdo** (proponha 3–4 a partir do `brand.md`);
  4. **datas importantes** do período (lançamentos, eventos, datas do nicho).

## Fase 2: P1, calendário (sem produzir)
Grave `.ai/calendario/<AAAA-MM>/CALENDARIO.md` no modelo de `pilares.md`: uma linha por publicação com data, canal, formato, pilar, tema, gancho e a skill que produz. Grave também `calendario.csv` com as mesmas colunas, para importar numa planilha ou ferramenta de agendamento.
- Equilibre os pilares e os formatos ao longo das semanas.
- Marque as peças-mãe e as que saem delas pelo `/repurpose`, para produzir menos e publicar mais.
- Mostre a visão por semana e pergunte **Aprovar** / **Ajustar**.

## Fase 3: Pronto para produzir
Aprovado, grave um `BRIEF.md` curto para cada item em `.ai/pecas/<data>-<slug>/` (tema, gancho, pilar, CTA, formato) e marque como `pendente`. Responda com o caminho do calendário e a sugestão de começar pela primeira peça-mãe da semana: `/start` lista os pendentes e encaminha cada um.
