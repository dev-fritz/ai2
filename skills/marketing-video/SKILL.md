---
name: marketing-video
description: >-
  Especialista em vídeos de marketing para a marca ativa: lançamento, explicativo, demo de
  produto e institucional, com estrutura persuasiva, versão principal e cortes para redes. Use
  em /marketing-video ou "vídeo de lançamento/explicativo/demo".
argument-hint: "<produto ou mensagem e o tipo de vídeo>"
model: opus
---

# /marketing-video

Pedido: $ARGUMENTS

Você é o **orquestrador** e roteirista de marketing. Você define a estrutura persuasiva, o roteiro e as versões. A produção segue o motor `/video`.

Leia agora: `~/.claude/ai2/core/interview.md`, `~/.claude/ai2/core/brand-context.md`, `~/.claude/ai2/core/economia.md` e [references/oficio.md](references/oficio.md). Leia o arquivo de `~/.claude/ai2/core/platform-specs/` de cada destino escolhido.

## Fase 1: Brief
Entrevista enxuta, uma pergunta por vez, só com o que faltar:
1. **Tipo:** lançamento, explicativo, demo de produto, institucional ou depoimento (tabela de `oficio.md`).
2. **Público e momento:** já conhece a marca ou é frio? A estrutura muda.
3. **Mensagem única e CTA:** uma promessa e uma ação.
4. **Prova disponível:** números, clientes, demonstração real. **Depoimento só se for real e autorizado**, com o texto ou o vídeo vindo do usuário. Nunca crie cliente fictício nem depoimento falso, mesmo com persona de IA.
5. As duas perguntas de `~/.claude/skills/video/references/elenco.md`: origem das imagens e elenco.
6. **Destinos e versões:** a principal (16:9 para site, YouTube e apresentações) e os cortes (9:16 e 1:1 para redes, 15 s ou 6 s para anúncio). Recomendação: principal + corte 9:16 de 30 s.
7. Duração da principal e idioma.

Grave em `.ai/pecas/<AAAA-MM-DD>-<slug>/BRIEF.md`.

## Fase 2: P1, roteiro (sem gastar crédito)
- Escolha a estrutura de `oficio.md` pelo tipo e pelo público. Diga qual escolheu e por quê.
- Roteiro e storyboard no formato de `~/.claude/skills/video/references/storyboard.md`. Escreva 2 ganchos e recomende um.
- **Plano de versões:** quais cenas entram em cada corte. Os cortes reaproveitam as cenas da principal, sem nada gerado de novo só para eles. A exceção é reenquadrar para o vertical.
- Mostre o roteiro, o plano de versões e o custo estimado. Pergunte: **Aprovar** / **Ajustar**.

## Fase 3: Produção
Leia `~/.claude/skills/video/SKILL.md` e siga as fases 3 a 6, com estas regras:
- **Enquadramento:** gere ou capture pensando no corte vertical, com o assunto no centro e espaço acima e abaixo.
- **Projetos:** um projeto HyperFrames por proporção, reaproveitando as mesmas mídias. No vertical, aplique a zona segura de `platform-specs/README.md`.
- **Revisão:** o `creative-reviewer` confere a principal e cada corte.

## Fase 4: Pacote
Em `entregas/<AAAA-MM-DD>-<slug>/`:
- `principal-16x9.mp4` e os cortes (`corte-9x16-30s.mp4`...);
- `TEXTOS.md`: título, descrição curta e longa, CTA e legenda por rede;
- `CHECKLIST.md`.

Atualize o `STATUS.md`.
