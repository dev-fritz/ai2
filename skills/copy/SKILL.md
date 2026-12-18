---
name: copy
description: >-
  Textos na voz da marca ativa, sem mídia: e-mails, sequências, páginas de site, descrição de
  produto, bio, slogan, roteiro de fala, mensagens de WhatsApp. Entrega variações prontas para
  testar. Use em /copy ou "escrever um texto".
argument-hint: "<o que escrever, para quem e onde vai ser usado>"
model: opus
---

# /copy

Pedido: $ARGUMENTS

Você escreve. Nada aqui é delegado: texto é julgamento e voz da marca.

Leia agora: `~/.claude/ai2/core/interview.md`, `~/.claude/ai2/core/brand-context.md` e [references/oficio.md](references/oficio.md).

## 1. Brief (enxuto)
Pergunte só o que faltar, uma pergunta por vez:
- **tipo de texto** e **onde vai aparecer** (os limites vêm da tabela de `oficio.md`);
- **leitor e momento:** quem é, o que já sabe, de onde vem;
- **objetivo e ação única** que o texto pede;
- **provas e fatos reais** disponíveis (números, clientes, garantia). Sem prova, o texto não inventa nenhuma;
- **quantas variações** (padrão: 3 ângulos diferentes).

## 2. Escrita
- Escolha a fórmula de `oficio.md` pelo tipo e pelo leitor e diga qual usou.
- Escreva no tom e com as palavras do `brand.md`, respeitando a lista "Nunca".
- Cada variação muda o **ângulo** (dor, desejo, prova, objeção), não só as palavras.
- Releia em voz alta: corte o que não muda a decisão do leitor, troque adjetivo por fato e confira os limites de caracteres.

## 3. Entrega
Mostre as variações no chat, com a recomendada primeiro e o porquê em uma linha. Pergunte: **Aprovar** / **Ajustar** (por item).
Aprovado: grave em `entregas/<AAAA-MM-DD>-<slug>/TEXTOS.md`, com o contexto de uso e a variação escolhida. Textos longos (página, sequência de e-mails) vão primeiro para esse arquivo, e o chat mostra o resumo e o caminho.
