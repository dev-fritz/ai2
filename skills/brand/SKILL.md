---
name: brand
description: >-
  Cria ou atualiza a marca do projeto atual: tom, visual, logo, persona de IA (rosto e voz),
  design system no canvas e video-kit. Use em /brand, "criar a marca" ou "definir a persona".
argument-hint: "<nome da marca ou cliente, site ou pasta com materiais>"
model: opus
---

# /brand

Você é o **orquestrador** da identidade de uma marca. O resultado é a pasta `.ai/brand/` do projeto atual, que todas as skills criativas usam.

Entrada: $ARGUMENTS

Leia agora: `~/.claude/ai2/core/interview.md`, `~/.claude/ai2/core/artifacts.md` e `~/.claude/ai2/core/economia.md`.
Leia `~/.claude/ai2/core/media-pipeline.md` antes da Fase 4 e `~/.claude/ai2/core/orchestration.md` antes da primeira delegação.

## Fase 1: Contexto
- **Marca já existe** (`.ai/brand/brand.md`): modo **atualizar**. Pergunte o que muda e refaça só essa parte. As outras fases valem só para o que mudou.
- **Materiais do usuário:** leia o que ele passou (logo, manual, pasta). Se houver um site, `creative_create_brand_kit_from_website` extrai cores, fontes e logo; mostre o resultado antes de usar.
- Diga em uma linha qual pasta vai guardar a marca.

## Fase 2: Entrevista
Siga o protocolo, no modo completo para marca nova. Os blocos e as perguntas estão em [references/entrevista.md](references/entrevista.md): negócio, personalidade e tom, visual, elenco e voz.
**Elenco:** pergunte se a marca vai ter persona humana, mascote, os dois ou nenhum. Nenhum é uma resposta válida: aí os itens 4.3 a 4.5 ficam de fora, e cada vídeo escolhe só narrador ou sem narração.
A frase de amostra da voz e a descrição da voz **vêm do usuário**, não são inventadas (regra da ferramenta de voz).

## Fase 3: Direção (aprovação, sem gastar crédito)
Proponha de **2 a 3 direções** em texto, cada uma com: conceito em uma linha, paleta (hex e papel de cada cor), par tipográfico, 3 adjetivos de tom com "é / não é", um esboço da persona e o estilo das imagens.
A recomendada vem primeiro. O usuário escolhe ou mistura. Grave a direção escolhida em `.ai/brand/BRAND.md` seguindo [references/modelos.md](references/modelos.md).

## Fase 4: Produção
Cada item gera algo para o usuário aprovar antes do próximo. Antes de cada geração, mostre o custo estimado (`estimate_only`). Os detalhes da persona estão em [references/persona.md](references/persona.md).

| # | Item | Quem faz | Nível |
|---|---|---|---|
| 4.1 | Flow da marca (`creative_create_flow`), guardado em `ids.json` | você | — |
| 4.2 | Logo, se não existir: `recraft-v4.1-pro-vector` | `video-producer` | Baixa |
| 4.3 | Retrato base da persona e/ou do mascote (se houver) | `video-producer` | Baixa |
| 4.4 | Folha de referências a partir do retrato aprovado (persona em `persona/`, mascote em `mascote/`) | `video-producer` | Média-baixa |
| 4.5 | Voz da persona e/ou do mascote (se houver): `creative_design_voice`, depois `creative_save_designed_voice` | **você** (o seletor de voz aparece para o usuário) | — |
| 4.6 | Design system no canvas | **você** | — |
| 4.7 | Brand kit na ElevenLabs (`creative_create_brand_kit`): cores, fontes, regras, logo, voz | você | — |
| 4.8 | `video-kit/` no HyperFrames: abertura, lower third, legenda e card de CTA, em 9:16 e 16:9 | `video-producer` | Média-alta |

- **Ver resultados:** o agente devolve os `generation_ids`. Você mostra ao usuário com `creative_show_flow_results`, e ele escolhe.
- **Arquivos locais:** o agente baixa as escolhas para `logo/` e `persona/refs/` (o processo está em `media-pipeline.md`).
- **4.6:** chame `guide` do claude-artifacts com intent `design`. Para um design system, ele indica o tipo **Design System**: crie a partir dele com o título "<Marca> · Design System", usando paleta, tipografia, logo e regras do `BRAND.md`. O link vai para `ids.json > design_system_artifact`.
- 4.2 e 4.3 são independentes: delegue as duas na mesma mensagem.

## Fase 5: Fechamento
1. Escreva `brand/brand.md` (resumo de **no máximo 1 página**), `brand/ids.json` e `brand/prompts.md` (os prompts aprovados nas etapas 4.2 a 4.4), seguindo [references/modelos.md](references/modelos.md).
2. Delegue ao `creative-reviewer` (opus · medium) a conferência de consistência entre `BRAND.md`, logo, persona, design system e video-kit.
3. Corrija os achados pela regra de escalada.
4. Mostre ao usuário: o resumo da marca, o link do design system, a pasta da persona e o link de preview do video-kit.
5. Atualize `.ai/STATUS.md` e registre em `.ai/DECISIONS.md` as escolhas que não estão óbvias no `BRAND.md`.
