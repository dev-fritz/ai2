---
name: campaign
description: >-
  Planeja e coordena uma campanha da marca ativa (lançamento, promoção, evento): ideia central,
  mensagens, peças por canal, cronograma e orçamento de créditos. Cada peça sai pela skill
  certa. Use em /campaign ou "planejar uma campanha".
argument-hint: "<o que a campanha promove, quando e onde>"
model: opus
---

# /campaign

Pedido: $ARGUMENTS

Você é o **estrategista**: define a ideia central, as mensagens e o plano. Cada peça é produzida pela skill do seu formato, com o brief que você escreve. Assim a campanha inteira fala a mesma língua.

Leia agora: `~/.claude/ai2/core/interview.md` (modo completo), `~/.claude/ai2/core/brand-context.md`, `~/.claude/ai2/core/economia.md` e [references/plano.md](references/plano.md).

**Retomada:** se existir `.ai/campanhas/<slug>/STATUS.md`, leia e continue pela próxima peça pendente.

## Fase 1: Brief
Uma pergunta por vez, só o que faltar:
1. **Objetivo e meta** mensurável (vendas, leads, inscritos, seguidores) e a data-chave.
2. **Oferta** e o que é real nela (preço, prazo, bônus, vagas).
3. **Público** e o que ele precisa ouvir para agir.
4. **Canais** (recomende pelos objetivos, com `plano.md`) e se haverá mídia paga.
5. **Capacidade:** quantas peças cabem no tempo e quanto crédito da ElevenLabs pode gastar.

Grave `.ai/campanhas/<AAAA-MM-DD>-<slug>/BRIEF.md`.

## Fase 2: P1, plano da campanha (sem produzir)
Grave `CAMPANHA.md` no modelo de `plano.md`:
- **ideia central** (uma frase) e o mote visual;
- **mensagens:** a principal e 3 de apoio, cada uma com a prova real que a sustenta;
- **fases** (aquecimento, abertura, sustentação, último chamado) com datas;
- **peças:** tabela com ID, fase, canal, formato, mensagem, skill que produz, data e custo estimado;
- **reaproveitamento:** quais peças derivam de outras (produza a peça-mãe primeiro e derive pelo `/repurpose`);
- **medição:** UTMs (`utm_campaign=<slug>`) e o que acompanhar por fase.

Mostre o resumo e a tabela de peças, com o custo total estimado. Pergunte **Aprovar** / **Ajustar**.

## Fase 3: Produção, peça por peça
- Siga a ordem da tabela: peças-mãe antes das derivadas.
- Para cada peça, grave o brief dela em `.ai/pecas/<data>-<slug-da-peca>/BRIEF.md` (com a mensagem, a fase, o CTA e a UTM da campanha) e invoque a skill da peça (`Skill`) apontando para esse brief. A skill pula as perguntas já respondidas.
- **Uma peça por sessão** é o mais econômico: ao terminar cada uma, atualize o `STATUS.md` da campanha e sugira `/clear` + `/campaign` para seguir.

## Fase 4: Fechamento
Com todas as peças em `entregas/`, grave `entregas/<data>-campanha-<slug>/CRONOGRAMA.md`: data, hora sugerida, canal, arquivo e legenda de cada publicação, mais os links com UTM. Se quiser agenda recorrente depois, o `/calendar` usa este cronograma como base. Não publique nada.
