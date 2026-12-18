# Persona: retrato, referências e voz

A persona aparece em todos os vídeos da marca. Se ela mudar de uma peça para outra, a marca perde reconhecimento. Por isso as referências são feitas uma vez, com cuidado.

## 4.3 Retrato base
- Modelo: `gemini-3-pro-image` (o melhor para manter um personagem igual entre imagens).
- Prompt: descrição física completa da ficha, roupa típica, fundo neutro de estúdio, luz suave frontal, enquadramento do peito para cima, olhando para a câmera, expressão neutra e simpática, fotografia realista. Proporção 4:5.
- O usuário escolhe uma variação. Se nenhuma servir, pegue o feedback, ajuste o prompt e gere de novo uma vez.

## 4.4 Folha de referências
Gere a partir do retrato aprovado, **conectado como referência** (`connect_from` com o nó de asset do retrato escolhido):
| Arquivo | Conteúdo |
|---|---|
| `refs/01-frente.png` | o retrato base aprovado |
| `refs/02-tres-quartos.png` | rosto em 3/4, mesma luz |
| `refs/03-perfil.png` | perfil |
| `refs/04-meio-corpo.png` | da cintura para cima, no cenário típico |
| `refs/05-sorrindo.png` | expressão alegre |
| `refs/06-explicando.png` | falando e gesticulando, boca entreaberta |

- Cada prompt começa com "a mesma pessoa da imagem de referência, idêntica no rosto, no cabelo e no tom de pele".
- O usuário aprova o conjunto. Uma imagem que destoa é refeita sozinha.
- `refs/04` e `refs/06` são os pontos de partida padrão para a persona falando nos vídeos.

## Ficha `persona/persona.md`
```
# <Nome da persona>
Papel: ...
Aparência: idade aparente, traços, cabelo, tom de pele (o texto exato usado nos prompts)
Roupa padrão: ...
Cenário padrão: ...
Energia e jeito de falar: ...
Frases que diz: ... | Nunca diz: ...
Voz: <descrição> · voice_id em ids.json
Prompt-base: <o trecho que abre todo prompt com a persona>
```

## 4.5 Voz (você faz, na conversa principal)
1. `creative_design_voice` com a descrição, a frase e o idioma que **o usuário** deu. O resultado mostra 3 prévias num seletor.
2. Espere o usuário escolher. Ele pode editar a frase e regenerar no próprio seletor; não chame a ferramenta de novo por conta própria.
3. `creative_save_designed_voice` com a prévia escolhida. Grave o `voice_id` em `ids.json` e na ficha.
