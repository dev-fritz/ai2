# Formato do roteiro, do storyboard e dos custos

## `ROTEIRO.md`
```
# <título> · <duração>s · <formato>
Gancho escolhido: ...
| t (s) | Fala / narração | Texto na tela |
|---|---|---|
| 0–2 | ... | ... |
CTA final: ...
```

## `STORYBOARD.md`
Uma seção por cena. O `video-producer` executa a partir daqui, sem ver a conversa.
```
## Cena 01 · 0–2s · tipo: ia-video | persona-fala | motion | captura
Objetivo da cena: <o que o público sente ou entende>
Visual: <o que aparece, enquadramento, câmera, luz>
Prompt do frame-chave (<modelo>, <proporção>):
  <prompt completo; com persona, começa pelo prompt-base da ficha>
Referências: persona/refs/04-meio-corpo.png | produto/... | nenhuma
Prompt do movimento (<modelo de vídeo>, <duração>s):
  <o que se move, movimento de câmera, ritmo>
Fala (persona-fala): "<texto exato>" · voice_id da marca
Texto na tela: "<texto>" · posição · template do video-kit
Áudio: narração | fala da persona | trilha | sfx: <descrição>
Transição para a próxima: corte seco | <bloco do registry>
```
- Uma cena `motion` não tem prompt de IA, só o template e o texto.
- Uma cena `captura` mostra o produto real: no lugar dos prompts vai o **comando ou procedimento de captura** (flags, câmera, duração, quadros por segundo) e o resultado esperado. Não gasta créditos.
- Cenas de vídeo de IA têm de 4 a 8 segundos. Uma fala longa da persona é dividida em cenas.
- Formato vertical: o rosto e o texto ficam dentro da área de segurança (80% central, longe da faixa inferior onde ficam os botões e a legenda da plataforma).

## `CUSTOS.md`
```
| Etapa | Item | Modelo | Qtde | Estimativa | Real |
|---|---|---|---|---|---|
| P2 | frames-chave | gemini-3-pro-image | 5 | ... | ... |
| P2 | narração | eleven_v4 | 1 | ... | ... |
| Vídeo | cenas ia-video | bytedance-seedance-v2.5 | 3 × 5s | ... | ... |
| Vídeo | persona-fala | bytedance-omnihuman-v1.5 | 2 | ... | ... |
| Vídeo | trilha | eleven_music_v2_5 | 1 | ... | ... |
Total estimado: ... · Total real: ...
```

## `STATUS.md` da peça
```
Etapa: P1 | P2 | geração | P3 | entregue
flow_id: ...
Escolhas: cena01 frame=<generation_id> video=<generation_id> · ...
Próximo passo: ...
```
