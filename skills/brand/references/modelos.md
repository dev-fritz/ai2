# Modelos dos arquivos da marca

## `BRAND.md` (completo)
```
# <Marca>
## Entrevista            respostas brutas, por bloco
## Posicionamento        o que é, para quem, diferencial, concorrentes
## Tom de voz            3 adjetivos com é/não é, tratamento, gírias/emojis, palavras proibidas, exemplos
## Visual                paleta (hex + papel + uso), tipografia (títulos/corpo, pesos), estilo de imagem, o que evitar
## Logo                  versões, área de respiro, fundos permitidos
## Persona               resumo + link para persona/persona.md
## Regras de vídeo       ritmo, música, legendas, CTA padrão
```

## `brand.md` (resumo, no máximo 1 página: é o que os agentes leem)
```
# <Marca> · resumo
Em uma frase: ...
Público: ...
Tom: <adj1> (não <x>) · <adj2> (não <y>) · <adj3> (não <z>) · trata por <você/tu> · emojis: <sim/não>
Nunca: <palavras, temas, estilos>
Cores: primária #xxxxxx · secundária #xxxxxx · destaque #xxxxxx · fundo #xxxxxx · texto #xxxxxx
Fontes: títulos <família peso> · corpo <família peso>
Imagens: <estilo em 1 linha>
Persona: <nome>, <papel>; refs em persona/refs/; prompt-base em persona/persona.md
CTA padrão: ...
Idioma: pt-BR
```

## `ids.json`
```json
{
  "marca": "<nome>",
  "flow_marca": "<flow_id>",
  "voice_id": "<id>",
  "brand_kit_id": "<id>",
  "design_system_artifact": "<url>",
  "logo_generation_id": "<id>",
  "persona_generation_ids": { "01-frente": "<id>", "02-tres-quartos": "<id>" },
  "modelos": {
    "persona": "gemini-3-pro-image",
    "imagem": "gpt-image-2",
    "video": "bytedance-seedance-v2.5",
    "persona_fala": "bytedance-omnihuman-v1.5",
    "tts": "eleven_v4",
    "musica": "eleven_music_v2_5"
  }
}
```

## `prompts.md`
```
## <uso> · <modelo> · <data>
<prompt exato>
Resultado: aprovado | ajustado (o que mudou)
```
