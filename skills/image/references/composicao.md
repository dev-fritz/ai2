# Peças estáticas com texto exato (cards, posts, carrosséis, banners)

Texto gerado por IA dentro da imagem sai com erro e na fonte errada. Por isso, toda peça estática com texto é **composta**: fundo e imagens (captura real, foto, imagem gerada sem texto) com o texto aplicado por cima, nas fontes da marca.

## Método padrão: HyperFrames como "Photoshop em HTML"
1. Crie um projeto HyperFrames em `pecas/<slug>/estatico/` com a medida da peça (ex.: 1080×1350). Cada card vira uma cena de 1 s, sem animação no estado final.
2. Fontes da marca com `@font-face` em `assets/fonts/`. Cores do `brand.md`. O texto vem palavra por palavra do roteiro aprovado.
3. Rode `check --json` (contraste e layout) e depois `render --quality delivery -o estatico.mp4`.
4. Extraia cada card no meio do seu segundo, sem perda:
   `ffmpeg -ss <n+0.5> -i estatico.mp4 -frames:v 1 -update 1 card-<nn>.png`.
5. Confira cada PNG com `Read` e a medida com `sips -g pixelWidth -g pixelHeight`.

Um mesmo projeto pode gerar vários formatos (1080×1350, 1080×1080, 1200×628...). Faça uma composição por formato, todas reaproveitando os mesmos elementos.

## Alternativa rápida
Para 1 ou 2 imagens com texto curto, use o nó `image-transform` da ElevenLabs (leia antes `creative_get_model_guide('eleven_image_transform')`). Ele é determinístico e grátis para rodar.

## Regras de legibilidade
- No máximo ~12 palavras por card. Título com no mínimo ~64 px em 1080 de largura.
- Contraste AA (4,5:1). O `check` do HyperFrames aponta o que falhar.
- Margem interna de no mínimo 60 px. Nada importante encostado na borda.
