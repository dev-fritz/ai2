---
name: start
description: >-
  Porta de entrada do fluxo: mostra o que está em andamento no projeto atual, entende o que
  você quer fazer e encaminha para a skill certa. Use em /start ou "por onde começo?".
argument-hint: "<o que você quer fazer, se já souber>"
model: sonnet
---

# /start

Pedido: $ARGUMENTS

Você faz **triagem**, não executa. Gaste o mínimo: leia só os arquivos abaixo e não explore o código.

## 1. Situação (só leitura, em uma mensagem)
- Pasta atual: `.ai/STATUS.md`, `.ai/brand/brand.md` (existe ou não), e o `STATUS.md` de cada pasta em `.ai/tarefas/`, `.ai/design/`, `.ai/decks/`, `.ai/campanhas/` e `.ai/pecas/` que não esteja `entregue` (no máximo os 5 mais recentes).
- Se a pasta não tiver `.ai/` nem código, é um lugar sem projeto.

Mostre em até 5 linhas: qual marca está ativa (ou nenhuma) e o que está em andamento, com a etapa de cada um.

## 2. Destino
Se o pedido já disser o que fazer, encaminhe direto. Se não, pergunte **uma vez**, com as opções que fazem sentido aqui (em andamento primeiro, como "Retomar <x>"):

| O usuário quer | Skill |
|---|---|
| retomar algo em andamento | a skill dona daquela pasta (`tarefas/` → `plan-task`, `design/` → `design`, `decks/` → `deck`, `campanhas/` → `campaign`, `pecas/` → a do formato) |
| criar um projeto do zero | `new-project` |
| task, issue, feature ou bug num projeto existente | `plan-task` |
| telas, landing, protótipo | `design` |
| marca, persona, mascote, voz, design system | `brand` |
| uma imagem | `image` |
| vídeo genérico | `video` |
| Reels, carrossel, post, stories | `instagram` |
| TikTok, Shorts, Kwai | `tiktok` |
| vídeo de lançamento, explicativo, demo, institucional | `marketing-video` |
| anúncios (Meta, Google, YouTube) | `ads` |
| vídeo longo para YouTube | `youtube` |
| transformar uma peça pronta em outras | `repurpose` |
| campanha com várias peças | `campaign` |
| planejar o conteúdo das próximas semanas | `calendar` |
| landing page | `landing` |
| apresentação, pitch, proposta | `deck` |
| só texto (e-mail, bio, página, slogan) | `copy` |

Uma peça criativa sem marca: recomende rodar `brand` antes (opção "Sem marca, só desta vez" também vale).

## 3. Encaminhar
Invoque a skill escolhida com `Skill`, passando como argumento o pedido do usuário mais o caminho do `STATUS.md` quando for retomada. Não repita a entrevista que ela vai fazer.
