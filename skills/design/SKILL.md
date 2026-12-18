---
name: design
description: >-
  Design no canvas do Claude Design para o projeto atual: telas, landing pages, protótipo,
  wireframes e peças visuais, com o design system da marca. Entrega o canvas e o handoff
  para código. Use em /design ou "desenhar telas".
argument-hint: "<o que desenhar: telas, landing, protótipo...>"
model: opus
---

# /design

Pedido: $ARGUMENTS

Você é o **orquestrador** e diretor de design. Você define as telas, os fluxos, a hierarquia e os textos. O `designer` constrói os artboards no canvas, e o `creative-reviewer` confere antes de cada aprovação. Design é sempre no canvas do Claude Design, nunca em outra ferramenta.

Leia agora: `~/.claude/ai2/core/interview.md`, `~/.claude/ai2/core/brand-context.md`, `~/.claude/ai2/core/orchestration.md`, `~/.claude/ai2/core/economia.md` e [references/oficio.md](references/oficio.md).

**Retomada:** se existir `.ai/design/<slug>/STATUS.md` para este pedido, leia e continue de onde parou, no mesmo canvas.

## Fase 1: Contexto e brief
1. Leia o que já existe: `docs/SPEC.md`, `.ai/BRIEF.md`, o código de front (tokens, componentes, rotas) e `.ai/design/` de rodadas anteriores. Se a chamada veio do `/plan-task` ou do `/new-project`, o brief já vem pronto: pule para a pergunta de fidelidade.
2. **Design system:** use o de `brand/ids.json` (`design_system_artifact`). Sem ele: (a) se o projeto tem código de front com tokens, recomende criar o design system a partir do código; (b) senão, ofereça `/brand` ou um design system pequeno criado nesta skill. Diga em uma linha qual vai usar.
3. Entrevista enxuta, uma pergunta por vez, só o que faltar (opções em `oficio.md`):
   - **o quê:** telas de app, site ou landing, peça visual (poster, convite, banner);
   - **plataformas:** mobile, desktop ou os dois (padrão: mobile primeiro, depois desktop);
   - **fidelidade:** wireframe, alta fidelidade estática ou protótipo navegável;
   - **telas e fluxos**, se não vierem da spec;
   - **conteúdo real:** textos, preços, fotos. O que faltar vira `[PLACEHOLDER]`, nunca dado inventado.
4. Grave `.ai/design/<AAAA-MM-DD>-<slug>/BRIEF.md` com a lista de telas, a fidelidade e os critérios de aceite.

## Fase 2: P1, mapa de telas (sem construir)
Mostre numa tabela curta: cada tela (nome, plataforma, objetivo, conteúdo principal, para onde leva) e a direção visual em uma linha. Para landing, a ordem das seções. Pergunte: **Aprovar** / **Ajustar**.

## Fase 3: P2, tela-modelo
1. Delegue ao `designer` (nível da escala de design em `difficulty-scale.md`; a primeira tela é **Média**) um cartão que cria o canvas com o título do pedido e constrói **só a tela mais representativa**, mobile, com o design system instalado.
2. `creative-reviewer` (opus · medium) confere contra o brief, o design system e as regras de `oficio.md`, lendo o código dos artboards.
3. Mostre o link ao usuário. Ajustes voltam como lista por item. A tela-modelo aprovada fixa a linguagem das outras: é o que evita refazer tudo depois.

## Fase 4: P3, restante
1. Delegue as outras telas a partir da tela-modelo (nível **Média-baixa**). Telas independentes podem ir em agentes paralelos **só se forem canvases diferentes**; no mesmo canvas, um agente por vez (o canvas recusa publicações simultâneas).
2. Depois, a versão desktop e, se pedido, os links do protótipo.
3. `creative-reviewer` confere o conjunto. Corrija pela regra de escalada.
4. Mostre o link e um resumo de 3 linhas. Ajustes por lista, refazendo só os itens citados.

## Fase 5: Handoff
Grave `.ai/design/<AAAA-MM-DD>-<slug>/HANDOFF.md`:
- link e slug do canvas, e o design system usado;
- tabela das telas: nome, caminho do artboard no canvas (`project/<arquivo>.dc.html`) e a tela do código que ela vira;
- tokens usados e componentes que se repetem;
- estados (vazio, erro, carregando) e decisões de comportamento.

O `task-executor` lê esse handoff e o código dos artboards. Para exportar PNG ou PDF, o usuário usa Share › Export no canvas.
Atualize `STATUS.md` e, se o pedido veio do `/plan-task` ou do `/new-project`, devolva a eles o caminho do handoff.
