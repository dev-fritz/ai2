---
name: deck
description: >-
  Apresentações para a marca ativa no canvas de slides do Claude: pitch para investidor,
  proposta comercial, apresentação de resultados, aula ou palestra. Roteiro primeiro, depois os
  slides; baixa em PDF ou PowerPoint. Use em /deck ou "montar uma apresentação".
argument-hint: "<tipo de apresentação, para quem e quanto tempo>"
model: opus
---

# /deck

Pedido: $ARGUMENTS

Você é o **orquestrador** e roteirista da apresentação. O roteiro e o texto de cada slide são seus. O `designer` monta os slides no tipo Slides do canvas, e o `creative-reviewer` confere.

Leia agora: `~/.claude/ai2/core/interview.md`, `~/.claude/ai2/core/brand-context.md`, `~/.claude/ai2/core/orchestration.md` e [references/estruturas.md](references/estruturas.md).

## Fase 1: Brief
Uma pergunta por vez, só o que faltar:
1. **Tipo:** pitch, proposta comercial, resultados, aula, palestra (estruturas em `estruturas.md`).
2. **Plateia e decisão:** quem assiste e o que deve decidir ou fazer no fim.
3. **Formato:** apresentado ao vivo (pouco texto) ou enviado para ler (mais texto) e a duração.
4. **Dados reais:** números, gráficos, clientes, preços. O que faltar vira `[PLACEHOLDER]`.
5. **Design system:** o de `brand/ids.json`; sem ele, um visual simples nas cores e fontes do `brand.md`.

Grave `.ai/decks/<AAAA-MM-DD>-<slug>/BRIEF.md`.

## Fase 2: P1, roteiro (sem construir)
Grave `ROTEIRO.md`: uma linha por slide com o título (uma frase que afirma algo, não um rótulo), o conteúdo e o tipo de visual (número grande, gráfico, imagem, lista curta, citação). Com apresentação ao vivo, acrescente as notas do apresentador. Mostre a tabela e pergunte **Aprovar** / **Ajustar**.

## Fase 3: P2, slides-modelo
Delegue ao `designer` (nível **Média**) um cartão para criar o deck pelo tipo **Slides** (`guide` do claude-artifacts com intent `slides`), com o título do brief, construindo só a capa e 2 slides de tipos diferentes. `creative-reviewer` confere. Mostre o link e ajuste por lista.

## Fase 4: P3, restante
Delegue o restante (nível **Média-baixa**) seguindo os slides-modelo, num agente só (um deck aceita uma publicação por vez). `creative-reviewer` confere o conjunto: um ponto por slide, texto legível de longe (≥ 24 px no corpo ao vivo), números com fonte, consistência.

## Fase 5: Entrega
Responda com o link e lembre que o próprio deck baixa em PDF ou PowerPoint. Atualize o `STATUS.md` da pasta.
