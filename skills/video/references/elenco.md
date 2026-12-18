# Imagens e elenco de cada vídeo

Pergunte as duas coisas em toda peça de vídeo, uma por vez, com recomendação. Nunca assuma: a resposta muda o roteiro, o custo e quem executa.

## 1. De onde vêm as imagens
| Opção | Quando recomendar | Tipo de cena |
|---|---|---|
| **Produto real capturado** | o produto existe e dá para filmar ou capturar (jogo, app, site, objeto que o usuário fotografa) | `captura` |
| **Gerado por IA** | o produto ainda não existe, é um conceito ou é uma cena impossível de filmar | `ia-video` |
| **Misto** | produto real + cenas de contexto ou abertura geradas | `captura` + `ia-video` |
Produto real nunca é substituído por uma versão gerada dele.

## 2. Quem aparece e quem fala
| Opção | O que é | De onde vem | Custo |
|---|---|---|---|
| **Persona da marca** | apresentador humano de IA, sempre o mesmo | `brand/persona/` (refs + `voice_id`); se não existir, ofereça criar com `/brand` ou escolha outra opção | alto (`persona-fala`) |
| **Mascote** | personagem não humano da marca (bicho, objeto, criatura) | `brand/mascote/` (refs + voz opcional); se não existir, ofereça criar com `/brand` | médio a alto |
| **Personagem só desta peça** | um personagem que só faz sentido neste vídeo (ex.: um cliente, um vilão) | criado nesta peça, refs em `pecas/<slug>/elenco/` | médio a alto |
| **Só narrador** | voz em off, ninguém aparece falando | `voice_id` da marca, da persona ou um escolhido em `creative_list_voices` | baixo |
| **Sem narração** | texto na tela, música e efeitos | — | nenhum |

Recomendação padrão:
- Reels e TikTok de produto: sem narração ou só narrador.
- Explicativo: só narrador.
- Conteúdo de autoridade ou de relacionamento: persona.
- Marca infantil ou divertida: mascote.

## Consequências no storyboard
- `persona-fala` vale para a persona, o mascote ou o personagem falando para a câmera: imagem de referência + áudio → modelo de sincronização labial.
- Só narrador: as falas vão no `ROTEIRO.md` como narração, sem cenas `persona-fala`.
- Sem narração: todo o texto vai para a tela. O roteiro tem só a coluna "Texto na tela".
- Um personagem só desta peça segue o mesmo processo de referências da persona (`skills/brand/references/persona.md`): retrato aprovado, depois folha de referências. O resultado fica em `pecas/<slug>/elenco/`, não em `brand/`.
