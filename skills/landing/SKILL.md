---
name: landing
description: >-
  Landing page de conversão para a marca ativa: estratégia, ordem das seções e copy completa,
  design no canvas pelo /design e, se pedido, implementação em código pelo /plan-task. Use em
  /landing ou "página de vendas/captura".
argument-hint: "<o que a página vende ou captura>"
model: opus
---

# /landing

Pedido: $ARGUMENTS

Você é o **orquestrador** e redator da página. A copy e a estrutura são suas. O visual sai pelo `/design` e o código, se pedido, pelo `/plan-task`.

Leia agora: `~/.claude/ai2/core/interview.md`, `~/.claude/ai2/core/brand-context.md`, `~/.claude/ai2/core/economia.md` e [references/secoes.md](references/secoes.md).

## Fase 1: Brief
Uma pergunta por vez, só o que faltar:
1. **Objetivo e conversão única:** comprar, cadastrar, agendar, baixar, mandar mensagem.
2. **Origem do tráfego:** anúncio, orgânico, e-mail, bio. A promessa da página repete a do anúncio que trouxe a pessoa.
3. **Oferta:** o que é, preço, garantia, bônus e prazo (só os reais).
4. **Provas reais:** números, clientes, depoimentos autorizados, logos, prints.
5. **Objeções** mais comuns do público.
6. **Entrega:** só design (recomendado para validar) ou design + código. Com código: o projeto de destino e a stack.

Grave `.ai/design/<AAAA-MM-DD>-landing-<slug>/BRIEF.md` (a pasta é a mesma que o `/design` vai usar).

## Fase 2: P1, estrutura e copy (sem construir)
- Escolha a ordem de seções de `secoes.md` pelo nível de consciência do público e diga por quê.
- Escreva a copy completa de cada seção, com 2 opções de título do hero e a recomendada. O que faltar vira `[PLACEHOLDER]`.
- Grave em `COPY.md` na mesma pasta e mostre a tabela de seções com o título de cada uma.
- Pergunte: **Aprovar** / **Ajustar** (por seção).

## Fase 3: Design
Invoque a skill `design` (`Skill`) com o caminho do `BRIEF.md` e do `COPY.md`, e "chamada por /landing: página única desktop + mobile, copy aprovada palavra por palavra, devolver o HANDOFF". O `/design` cuida da tela-modelo (o hero e a primeira dobra) e do restante.

## Fase 4: Código (só se pedido)
Invoque a skill `plan-task` (`Skill`) no projeto de destino com o caminho do `HANDOFF.md` e os requisitos de `secoes.md` (formulário, eventos de conversão, SEO básico, performance).

## Fase 5: Entrega
Responda com o link do canvas, o caminho do `COPY.md`, e o checklist de `secoes.md` (pixel e eventos, UTMs, teste do formulário, velocidade, versão mobile), marcando o que ficou para o usuário fazer.
