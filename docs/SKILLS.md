# Guia das skills

Cada skill: para que serve, o que ela pergunta, onde você aprova e o que ela entrega. Todas seguem as regras comuns de `core/` (entrevista uma pergunta por vez, aprovação antes de gastar, estado em `.ai/`). Nenhuma publica, sobe campanha ou commita sem você pedir.

- [Entrada](#entrada): `/start`
- [Código e produto](#código-e-produto): `/new-project` · `/plan-task` · `/design` · `/deck`
- [Marca e mídia](#marca-e-mídia): `/brand` · `/image` · `/video`
- [Marketing](#marketing): `/instagram` · `/tiktok` · `/youtube` · `/marketing-video` · `/ads` · `/landing` · `/copy` · `/repurpose` · `/campaign` · `/calendar`

---

## Entrada

### `/start`
**Para quê:** a porta de entrada. Lê o estado do projeto (marca ativa e trabalhos em andamento em `.ai/`), mostra em poucas linhas e pergunta o que você quer fazer. Depois chama a skill certa, já com o caminho do trabalho a retomar.
**Quando usar:** quando não souber qual skill chamar, ou para retomar algo de outra sessão.
**Modelo:** sonnet (só faz triagem; a skill chamada usa o próprio modelo).
```
/start
/start quero divulgar o lançamento da versão 2
```

---

## Código e produto

### `/new-project`
**Para quê:** levar uma ideia do zero até a entrega que você realmente precisa.
**Pergunta:** um interrogatório completo, ramo por ramo: produto e jornada principal, **formato da entrega**, escopo, tipo de app, stack, qualidade, ambiente e deploy, repositório.

| Formato | Entrega |
|---|---|
| Documento | `docs/SPEC.md` completo (visão, escopo, dados, arquitetura, riscos, plano) |
| Design | telas e protótipo no canvas, pelo `/design` |
| POC | protótipo descartável da jornada principal |
| MVP | projeto rodando, testado e documentado |

**Aprovação:** a spec e o plano (t00, t01, t02…, cada tarefa com nível e modelo). Nada é criado antes.
**Execução:** o `task-executor` escreve todo o código; a skill revisa o diff de cada tarefa. A t01 é sempre o scaffold. No fim, instala do zero e roda a jornada principal de verdade.
**Entrega:** o projeto, `docs/SPEC.md`, `.ai/` com o estado, e um relatório com como rodar.
**Extras:** modelos de `AGENTS.md` para Go e React/TypeScript em `skills/new-project/references/agents-md/`.
**Modelo:** fable (troque no `SKILL.md` se não tiver acesso).
```
/new-project API de reservas para quadras esportivas
```

### `/plan-task`
**Para quê:** transformar uma task, issue ou bug num projeto existente em entrega.
**Pergunta:** primeiro lê o código, a issue e as specs; só pergunta o que o código não responde. Pergunta o formato quando não é óbvio (código, documento técnico, design ou POC) e oferece design antes do código quando a interface muda bastante.
**Aprovação:** resumo + plano de subtarefas com nível de dificuldade. Opções: aprovar, ajustar, ou só salvar o plano.
**Execução:** delega ao `task-executor`, em paralelo quando as tarefas não se tocam; revisa cada diff e roda a verificação.
**Entrega:** o código (ou `docs/rfcs/<slug>.md`), testes passando e um relatório. No fim oferece commit e PR com o `commit-pr`.
**Retomada:** o plano e o andamento ficam em `.ai/tarefas/<data>-<slug>/`.
```
/plan-task https://github.com/org/repo/issues/42
/plan-task adicionar exportação em CSV na tela de relatórios
```

### `/design`
**Para quê:** telas de app e site, landing pages, protótipo navegável, wireframes e peças visuais no canvas do Claude Design.
**Pergunta:** o que desenhar, plataformas (mobile primeiro), fidelidade (wireframe, alta fidelidade ou protótipo), telas e fluxos, conteúdo real. Usa o design system da marca; sem ele, propõe criar um.
**Aprovação, em três passos:**
1. mapa de telas em texto (nome, objetivo, conteúdo, para onde leva);
2. uma **tela-modelo**, que fixa a linguagem visual;
3. o restante, seguindo a tela-modelo, e depois a versão desktop.

**Entrega:** o link do canvas (exporta PNG, PDF ou HTML) e `.ai/design/<data>-<slug>/HANDOFF.md` com as telas, tokens, componentes e estados. O `task-executor` lê esse handoff e o código das telas para implementar.
```
/design app de agendamento: login, agenda do dia, detalhe do horário
```

### `/deck`
**Para quê:** apresentações no tipo Slides do canvas: pitch, proposta comercial, resultados, aula, palestra.
**Pergunta:** tipo, plateia e a decisão esperada, ao vivo ou para ler, duração, dados reais.
**Aprovação:** (1) roteiro slide a slide; (2) capa e 2 slides-modelo; (3) o restante.
**Entrega:** o link do deck, que baixa em PDF ou PowerPoint.
```
/deck proposta comercial para a rede de academias, 15 minutos
```

---

## Marca e mídia

### `/brand`
**Para quê:** criar ou atualizar a marca do projeto, que todas as skills criativas usam depois.
**Pergunta:** negócio e público, personalidade e tom, visual, **elenco** (persona humana, mascote, os dois ou nenhum) e voz. Se você tiver site, extrai cores, fontes e logo dele.
**Aprovação:** 2–3 direções em texto (conceito, paleta, tipografia, tom, estilo de imagem) antes de gerar qualquer coisa; depois, item por item, com o custo estimado.
**Produz:** logo (se não houver), retrato e folha de referências da persona ou do mascote, voz própria (o texto de amostra e a descrição da voz vêm de você), design system no canvas, brand kit na ElevenLabs e templates de vídeo (abertura, legenda, lower third, CTA).
**Entrega:** `.ai/brand/` com `brand.md` (resumo de 1 página que os agentes leem), `BRAND.md` (completo), `ids.json`, `prompts.md`, `logo/`, `persona/` ou `mascote/` e `video-kit/`.
```
/brand
/brand atualizar só a paleta
```

### `/image`
**Para quê:** imagens no estilo da marca: produto, persona, cenas, fundos, thumbnails.
**Pergunta:** onde vai ser usada (proporção), o que mostra, se tem texto. Texto exato nunca é gerado pela IA: a imagem sai limpa e o texto é composto por cima, nas fontes da marca.
**Aprovação:** prompt resumido, modelo e custo antes de gerar; depois você escolhe a variação. Ajustes pontuais editam a imagem escolhida em vez de gerar do zero.
**Entrega:** o arquivo em `entregas/` e o prompt anotado em `brand/prompts.md` para reaproveitar.
```
/image foto do produto numa mesa de madeira, 4:5 para o feed
```

### `/video`
**Para quê:** o motor de vídeo que as skills de marketing usam. Também funciona sozinho.
**Pergunta, sempre:**
1. **De onde vêm as imagens:** produto real capturado (app, site, jogo), gerado por IA, ou misto.
2. **Quem aparece e fala:** persona da marca, mascote, personagem só deste vídeo, só narrador, ou sem narração.

Mais: objetivo e CTA, canal e formato, duração, idioma.
**Aprovação:** (1) roteiro, storyboard e custo; (2) frames-chave e narração; (3) corte final.
**Execução:** o `video-producer` gera as cenas na ElevenLabs ou captura o produto real, e monta no HyperFrames (texto, motion, legendas, trilha). O `creative-reviewer` confere antes de cada aprovação.
**Entrega:** o vídeo em cada formato, legenda e checklist (inclui o rótulo de conteúdo de IA quando se aplica).
```
/video demo de 40 s do app mostrando o fluxo de cadastro
```

---

## Marketing

### `/instagram`
**Para quê:** Reels, carrossel, post de feed e stories.
**Pergunta:** formato (recomendado pelo objetivo: alcance → Reels, salvamentos → carrossel), objetivo e CTA, e as perguntas de imagem e elenco do `/video` quando for vídeo.
**Aprovação:** 3 ganchos e o roteiro, ou o texto de cada card, mais a legenda.
**Entrega:** arquivos nas medidas certas, capa do Reel, `LEGENDA.md` (legenda, 3–5 hashtags, texto alternativo) e checklist com os itens a conferir no app.
```
/instagram carrossel: 5 erros comuns ao declarar imposto de renda
```

### `/tiktok`
**Para quê:** vídeo curto para TikTok, YouTube Shorts e Kwai.
**Pergunta:** plataformas, objetivo, formato nativo (POV, tutorial rápido, lista, bastidor, trend adaptada), imagens e elenco.
**Diferencial:** 3 **variações de gancho** do mesmo vídeo (só os 2–3 s iniciais mudam), para testar qual retém mais.
**Entrega:** um vídeo por gancho, legenda por plataforma e `TESTE.md` (qual postar primeiro, o que medir, quando trocar).
```
/tiktok bastidor de como o pedido é embalado, para TikTok e Shorts
```

### `/youtube`
**Para quê:** vídeo longo (8–12 min por padrão).
**Pergunta:** tema e promessa, formato (tutorial, review, lista, história, ensaio), duração, imagens e elenco.
**Aprovação:** primeiro a **embalagem** (3 pares de título + thumbnail), depois o roteiro com capítulos e a descrição.
**Entrega:** vídeo 16:9, duas thumbnails para teste A/B, `legendas.srt`, `YOUTUBE.md` (títulos, descrição com capítulos, tags) e checklist.
```
/youtube tutorial: como montar um home office gastando pouco
```

### `/marketing-video`
**Para quê:** vídeos de lançamento, explicativo, demo de produto, institucional ou depoimento (só com cliente real e autorizado).
**Pergunta:** tipo, público (frio ou já conhece), mensagem única e CTA, provas reais, imagens e elenco, destinos.
**Diferencial:** versão principal em 16:9 e cortes para redes (9:16, 1:1, 15 s ou 6 s para anúncio) reaproveitando as mesmas cenas.
**Entrega:** principal + cortes, `TEXTOS.md` (título, descrições, legendas por rede) e checklist.
```
/marketing-video lançamento da versão 2 do app, 45 s
```

### `/ads`
**Para quê:** anúncios Meta (Facebook e Instagram), Google (Search, Display, Performance Max) e YouTube.
**Pergunta:** plataformas, objetivo e destino, oferta e provas, público e objeções, restrições de categoria, quantas variações testar.
**Diferencial:** copy conferida por script contra os limites de cada plataforma (`skills/ads/scripts/limites.py`), matriz de teste A/B (ângulos × criativos), checagem de políticas e UTMs.
**Entrega:** criativos em todas as medidas, `COPY.md` e `COPY.json`, `google-rsa.csv` pronto para colar no Google Ads Editor, `UTMS.md`, `TESTES.md` e checklist. Não cria campanha nem define verba.
```
/ads captação de leads para a aula gratuita, Meta e Google Search
```

### `/landing`
**Para quê:** landing page de venda ou captura.
**Pergunta:** conversão única, origem do tráfego, oferta, provas reais, objeções, só design ou design + código.
**Aprovação:** ordem das seções (pelo nível de consciência do público) e a copy completa, antes de desenhar.
**Entrega:** `COPY.md`, o design pelo `/design` e, se pedido, o código pelo `/plan-task`, mais um checklist (pixel, UTMs, formulário, velocidade, mobile).
```
/landing página de inscrição para o workshop de fotografia
```

### `/copy`
**Para quê:** só texto, na voz da marca: assunto e corpo de e-mail, sequências, páginas, descrição de produto, bio, slogan, roteiro de fala, WhatsApp.
**Pergunta:** tipo e onde aparece, leitor, objetivo e ação única, provas reais, quantas variações.
**Entrega:** 3 variações com ângulos diferentes (dor, desejo, prova, objeção), a recomendada primeiro; a aprovada vai para `entregas/<data>-<slug>/TEXTOS.md`.
```
/copy sequência de 3 e-mails de boas-vindas para quem baixou o e-book
```

### `/repurpose`
**Para quê:** transformar uma peça pronta (vídeo longo, live, podcast, artigo, Reels, carrossel) em várias outras, sem gerar de novo.
**Pergunta:** a origem e os destinos. Vídeo ou áudio sem roteiro é transcrito primeiro.
**Aprovação:** mapa de derivados: cada peça com o trecho de origem, o novo gancho e a legenda.
**Entrega:** cortes verticais com legenda, carrossel, e-mail, artigo ou posts, numa pasta por destino, mais a ordem sugerida de publicação.
```
/repurpose entregas/2026-03-10-tutorial-home-office para Reels e carrossel
```

### `/campaign`
**Para quê:** uma campanha inteira (lançamento, promoção, evento) com várias peças falando a mesma língua.
**Pergunta:** objetivo e meta, data-chave, oferta, público, canais, mídia paga, capacidade e orçamento de créditos.
**Aprovação:** `CAMPANHA.md` com a ideia central, mensagens com prova, fases, tabela de peças (canal, formato, skill, data, custo) e medição.
**Execução:** grava o brief de cada peça e chama a skill do formato; as peças derivadas saem pelo `/repurpose`. O mais econômico é uma peça por sessão: a campanha retoma de onde parou.
**Entrega:** as peças em `entregas/` e um `CRONOGRAMA.md` com data, canal, arquivo, legenda e link com UTM de cada publicação.
```
/campaign lançamento do curso em 3 semanas, Instagram, e-mail e anúncios
```

### `/calendar`
**Para quê:** calendário editorial das próximas semanas.
**Pergunta:** período, canais e frequência que você consegue manter, pilares de conteúdo, datas importantes.
**Entrega:** `CALENDARIO.md` e `calendario.csv` (para planilha ou ferramenta de agendamento), e um brief curto por item, que o `/start` lista como pendente.
```
/calendar próximas 4 semanas, Instagram e TikTok
```
