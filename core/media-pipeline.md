# Pipeline de mídia

Toda skill que gera imagem ou vídeo segue este pipeline. O idioma padrão é PT-BR.

Em toda peça de vídeo, pergunte (opções em `~/.claude/skills/video/references/elenco.md`):
- **de onde vêm as imagens:** produto real, IA ou misto;
- **quem aparece e quem fala:** persona da marca, mascote, personagem só da peça, só narrador ou sem narração.

A persona da marca é uma das opções, não o padrão obrigatório.

## Ferramentas
- **ElevenLabs (conector completo):** é o conector que tem `creative_generate_video`. Se só o restrito estiver disponível (o que não gera imagem nem vídeo), pare e peça ao usuário para adicionar o conector completo: `https://api.elevenlabs.io/v1/mcp`.
- **HyperFrames:** montagem, motion graphics, texto na tela, legendas, CTA e render final. Leia a skill `hyperframes` antes do primeiro uso numa sessão.
- **Produto real primeiro:** se o produto existe (jogo, app, site), as cenas que o mostram são `captura` do produto real: ferramentas de dev, screenshot em sequência, `npx hyperframes capture <url>` para sites. A IA só entra no que não existe.
- **Divisão:** cenas filmadas e a persona saem da IA. Texto, gráficos, transições, legendas e cards saem do HyperFrames, porque é mais barato, preciso e editável.

## Antes de gerar
1. Leia a marca (`brand-context.md`).
2. Crie **um flow por peça** com `creative_create_flow` e grave o `flow_id` no `STATUS.md` da peça. Tudo da peça vai nesse flow, porque nós de flows diferentes não se conectam.
3. Rode `creative_get_flow_node_types` uma vez e confirme os modelos de `ids.json > modelos`. Antes de escrever o prompt de um modelo que ainda não está em `prompts.md`, leia `creative_get_model_guide` dele.

## Modelos de partida (confirme na lista do workspace)
| Uso | Modelo |
|---|---|
| Persona e personagem consistente entre cenas | `gemini-3-pro-image` |
| Imagem com texto, mockup, layout | `gpt-image-2` ou `flux-3-image` |
| Logo e vetor | `recraft-v4.1-pro-vector` |
| Foto de produto realista | `bytedance-seedream-5-pro` |
| Cena de vídeo a partir do frame-chave | `bytedance-seedance-v2.5` (padrão) ou `kling-3-pro` (consistência, 4K) |
| Persona falando (imagem + áudio) | `bytedance-omnihuman-v1.5` ou `creatify-aurora` |
| Narração e voz da persona | nó `tts` com o `voice_id` da marca, `eleven_v4`, `language_code` do idioma |
| Trilha | nó `music`, `eleven_music_v2_5`, instrumental |
| Efeito sonoro | nó `sfx` |

## Os três pontos de aprovação
**P1. Roteiro (sem gastar crédito)**
- O orquestrador escreve `ROTEIRO.md` (falas com tempo) e `STORYBOARD.md`. Use `skills/video/references/storyboard.md`.
- Cada cena tem um tipo: `ia-video`, `persona-fala` ou `motion`. Também tem duração, prompt, referências e texto na tela.
- Para cada geração planejada, rode `estimate_only: true` e some tudo em `CUSTOS.md`.
- Mostre o roteiro, o storyboard resumido e a estimativa de custo dos frames. Peça aprovação.

**P2. Frames-chave e narração**
- O `video-producer` gera um frame-chave por cena `ia-video` e `persona-fala`, sempre com as referências da persona conectadas, mais a narração (TTS).
- Mostre os frames com `creative_show_flow_results`. O usuário escolhe uma variação por cena, ou pede ajuste naquela cena.
- Depois do revisor, mostre a estimativa do vídeo (a parte cara) e peça aprovação.

**Geração e montagem (depois do P2)**
- Cada cena de vídeo usa o frame-chave escolhido como `start_frame`. A persona falando usa a imagem escolhida e o áudio da fala dela.
- Baixe cada resultado logo depois de gerado (a URL assinada expira): `creative_get_generations` → `full_res_url` → `curl -sfL "<url>" -o media/<cena>.<ext>`.
- Monte no HyperFrames dentro de `video/`, a partir do `brand/video-kit/`.

**P3. Corte final**
- Rode `npx hyperframes check` e o snapshot, depois o `creative-reviewer`.
- Abra o preview e mande o link ao usuário.
- Ajustes voltam como lista por item e só esses itens são refeitos.
- Aprovado: render `delivery` nos formatos pedidos e montagem do pacote em `entregas/`.

## Regras de geração
- Nunca repita a mesma chamada para "tentar de novo". Se o resultado ficou ruim, mostre ao usuário, ajuste o prompt e só então gere de novo, uma vez.
- `generations_count` fica no padrão da ferramenta.
- Registre em `brand/prompts.md` todo prompt que o usuário aprovou, com o modelo.
- Anote o custo real no `CUSTOS.md` ao lado da estimativa.

## Pacote de entrega
Em `entregas/<AAAA-MM-DD>-<slug>/`: os arquivos finais por formato, `LEGENDA.md` (legenda, hashtags, copy) e `CHECKLIST.md`. O checklist **sempre** inclui marcar o rótulo de "conteúdo gerado por IA" na plataforma. Não publique nem agende nada.
