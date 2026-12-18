# Ofício do /design

## O que desenhar, e em qual tipo de artifact
| Pedido | Tipo no canvas | Medidas |
|---|---|---|
| Telas de app mobile | Design | 390×844 por tela |
| Site, web app, dashboard, landing | Design (artboard de página, fluido) | largura 1280–1440, altura do conteúdo |
| Poster, convite, banner, peça visual | Design (tamanho fixo) | medida do destino |
| Tokens, componentes e regras da marca | Design System | — |
Peças para redes sociais em lote (carrossel, posts, anúncios) saem melhor no `/instagram` e no `/ads`, que entregam os arquivos prontos.

## Fidelidade
| Opção | Quando recomendar |
|---|---|
| **Wireframe** (cinza, sem marca) | estrutura e fluxo ainda em discussão; é o mais rápido |
| **Alta fidelidade estática** (padrão) | validar com cliente ou guiar o código |
| **Protótipo navegável** | testar o fluxo com usuários ou apresentar para investidor |

## Regras de qualidade (o revisor confere)
- **Conteúdo real.** Nada de lorem ipsum, números inventados ou depoimentos falsos. O que faltar vira `[SEU PREÇO]`.
- **Hierarquia:** uma ação principal por tela. O título diz onde a pessoa está.
- **Grade e espaço:** espaçamentos do design system, alinhamento consistente, nada encostado na borda.
- **Tipografia:** no máximo 2 famílias (as da marca) e 4–5 tamanhos por tela.
- **Acessibilidade:** contraste de 4,5:1 no texto, alvos de toque com ≥ 44 px, `<button>`, `<a>` e `<label>` de verdade, e cor nunca como único sinal.
- **Estados:** toda lista tem estado vazio e todo formulário tem erro e carregando, ao menos na tela-modelo.
- **Mobile primeiro:** a versão desktop reorganiza o layout e não só estica a tela.
- **Sem clichês de IA:** gradiente roxo-azul, cards com borda colorida à esquerda, emoji como ícone.

## Mapa de telas (P1)
| Tela | Plataforma | Objetivo | Conteúdo principal | Leva para |
|---|---|---|---|---|
| Início | mobile | ... | ... | Detalhe |

Landing: Hero (promessa + CTA) → Prova → Benefícios → Como funciona → Preço → FAQ → CTA final. Ajuste a ordem ao objetivo.
