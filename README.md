# ai2: skills e agentes para o Claude Code

Um conjunto de **18 skills** e **6 agentes** para o [Claude Code](https://claude.com/claude-code) que cobre desenvolvimento de software, design e marketing de conteúdo: do planejamento de uma feature ao Reels pronto para postar.

Toda skill segue o mesmo caminho:

**entrevista → brief → plano → aprovação → execução delegada → revisão → entrega**

- **Entrevista antes de fazer.** Uma pergunta por vez, sempre com uma resposta recomendada. Só pergunta o que não dá para descobrir lendo o projeto.
- **Você aprova o barato antes do caro.** Texto antes de imagem, imagem antes de vídeo, uma tela antes de todas.
- **Quem pensa não é quem executa.** A skill (o orquestrador) planeja e escreve. Agentes especializados executam, no modelo certo para a dificuldade de cada tarefa, e um revisor confere antes de você ver.
- **Nada é publicado sozinho.** As skills entregam um pacote pronto; publicar, subir campanha ou commitar é sempre decisão sua.
- **Tudo fica em disco.** O estado de cada trabalho fica na pasta `.ai/` do projeto, então dá para parar e retomar em outra sessão.

> As skills estão escritas em português e produzem conteúdo em PT-BR por padrão. Outros idiomas saem quando pedidos.

## Índice
- [Requisitos](#requisitos)
- [Instalação](#instalação)
- [Primeiros passos](#primeiros-passos)
- [Catálogo](#catálogo)
- [Como funciona](#como-funciona)
- [Estrutura do repositório](#estrutura-do-repositório)
- Guias detalhados: [docs/SKILLS.md](docs/SKILLS.md) e [docs/AGENTES.md](docs/AGENTES.md)

## Requisitos
| O quê | Para quais skills | Observação |
|---|---|---|
| Claude Code | todas | app desktop, CLI ou extensão de IDE |
| Acesso aos modelos Opus, Sonnet e Haiku | todas | o `/new-project` usa Fable por padrão; troque `model:` no `SKILL.md` se você não tiver acesso |
| Conector de artifacts do Claude (canvas do Claude Design) | `/design`, `/deck`, `/landing`, `/brand` | é o que cria telas, apresentações e o design system |
| Conector **completo** da ElevenLabs (`https://api.elevenlabs.io/v1/mcp`) | `/image`, `/video` e as de marketing | gera imagem, vídeo e voz; gasta créditos da sua conta ElevenLabs |
| Skill `hyperframes` | `/video`, `/instagram`, `/tiktok`, `/marketing-video`, `/youtube`, `/ads`, `/repurpose` | monta e renderiza vídeo a partir de HTML |
| `node`/`npx`, `ffmpeg`, `python3` | mídia e `/ads` | `./install.sh --check` confere |
| `git` e `gh` (GitHub CLI) | `/plan-task`, `/new-project`, `commit-pr`, `pr-reviewer` | |

Você não precisa de tudo: as skills de código funcionam só com o Claude Code, e as de mídia só pedem a ElevenLabs e o HyperFrames.

## Instalação
```bash
git clone <url-deste-repositório> ai2
cd ai2
./install.sh
```
O script cria **links simbólicos**; nada é copiado:

| Do repositório | Para |
|---|---|
| `skills/<nome>/` | `~/.claude/skills/<nome>` |
| `agents/<nome>.md` | `~/.claude/agents/<nome>.md` |
| `core/` | `~/.claude/ai2/core` (as skills leem as regras comuns por esse caminho) |

Como são links, um `git pull` já atualiza tudo. Rode o script de novo só quando entrar uma skill nova.

| Opção | O que faz |
|---|---|
| `./install.sh --dry-run` | mostra o que faria, sem mudar nada |
| `./install.sh --check` | só confere as dependências |
| `./install.sh --force` | se já existir um arquivo de verdade com o mesmo nome, move para `~/.claude/ai2/backup/<data>/` em vez de pular |
| `./install.sh --uninstall` | remove só os links que apontam para este repositório |
| `./install.sh --target <dir>` | instala em outra pasta (ou `CLAUDE_DIR=<dir>`) |

O script nunca apaga nada e pode rodar quantas vezes quiser. Depois de instalar, **abra uma sessão nova** do Claude Code.

## Primeiros passos
Abra o Claude Code na pasta do seu projeto e digite:
```
/start
```
Ele mostra o que está em andamento, pergunta o que você quer fazer e chama a skill certa. Ou chame direto:

```
/new-project app de agendamento para barbearias
/plan-task https://github.com/org/repo/issues/42
/brand
/instagram carrossel com 5 dicas de organização financeira
/ads campanha de leads para a aula gratuita, Meta e Google
/deck pitch de 10 minutos para investidores
```

**Conteúdo de marca:** rode `/brand` uma vez por projeto. Ela define tom, cores, fontes, logo, design system e, se você quiser, uma persona ou um mascote com voz própria. Todas as skills criativas leem essa marca depois. Para vários clientes, cada pasta de projeto tem a sua.

## Catálogo
Detalhes, perguntas e entregas de cada uma em [docs/SKILLS.md](docs/SKILLS.md).

### Entrada
| Skill | Para quê |
|---|---|
| `/start` | mostra o que está em andamento e encaminha para a skill certa |

### Código e produto
| Skill | Para quê |
|---|---|
| `/new-project` | projeto do zero: spec, design, POC ou MVP rodando e testado |
| `/plan-task` | task, issue ou bug num projeto existente: plano, execução e revisão |
| `/design` | telas, landing, protótipo e peças visuais no canvas do Claude Design, com handoff para código |
| `/deck` | apresentações (pitch, proposta, resultados, aula), baixam em PDF ou PowerPoint |

### Marca e mídia
| Skill | Para quê |
|---|---|
| `/brand` | identidade, design system, persona ou mascote (rosto e voz), templates de vídeo |
| `/image` | imagens no estilo da marca |
| `/video` | vídeo com produto real capturado ou cenas de IA, com persona, mascote, narrador ou sem narração |

### Marketing
| Skill | Para quê |
|---|---|
| `/instagram` | Reels, carrossel, post e stories, com legenda e hashtags |
| `/tiktok` | TikTok, YouTube Shorts e Kwai, com variações de gancho para teste |
| `/youtube` | vídeo longo com título, thumbnail, capítulos e legendas |
| `/marketing-video` | lançamento, explicativo, demo e institucional, mais cortes para redes |
| `/ads` | anúncios Meta, Google e YouTube: copy nos limites, criativos, testes e UTMs |
| `/landing` | landing page: estratégia, copy, design e (opcional) código |
| `/copy` | textos na voz da marca: e-mail, página, bio, slogan, WhatsApp |
| `/repurpose` | uma peça pronta vira várias para outros canais |
| `/campaign` | campanha com ideia central, peças por canal e cronograma |
| `/calendar` | calendário editorial das próximas semanas |

### Agentes
Chamados pelas skills; você não precisa chamá-los. Detalhes em [docs/AGENTES.md](docs/AGENTES.md).

| Agente | Papel |
|---|---|
| `task-executor` | escreve o código de uma subtarefa do plano |
| `designer` | monta telas e slides no canvas |
| `video-producer` | gera mídia na ElevenLabs, monta e renderiza no HyperFrames, empacota |
| `creative-reviewer` | revisa peças e designs, somente leitura |
| `commit-pr` | commits atômicos e PR, só quando você pede |
| `pr-reviewer` | revisão de PR, somente leitura |

## Como funciona

### Orquestrador e agentes
A skill que você chama é o **orquestrador**: entrevista, decide, escreve roteiro, copy e prompts, e monta um **cartão de tarefa** autocontido para cada execução. O agente recebe só o cartão (não a conversa), executa e devolve um relatório curto. O orquestrador confere o resultado real (o diff, a imagem, o vídeo) antes de seguir.

### Escala de dificuldade
Cada tarefa delegada recebe um nível, e o nível escolhe o modelo e o esforço. Exemplos para código:

| Nível | Modelo · esforço | Exemplo |
|---|---|---|
| Baixa | sonnet · medium | config, boilerplate, CRUD igual a um existente |
| Média | opus · medium | regra de negócio com casos de borda |
| Alta | opus · xhigh | auth, pagamentos, bug de causa desconhecida |
| Complexa | fable · high | redesenho de arquitetura |

Se uma tarefa falha por especificação, o cartão é corrigido e volta para o mesmo agente; se falha por capacidade, sobe um nível. Na terceira falha, a skill para e traz o diagnóstico para você. A escala completa (código, criação e design) está em `core/difficulty-scale.md`.

### Pontos de aprovação
- **Mídia:** (1) roteiro e custo estimado; (2) frames-chave e narração; (3) corte final. Créditos de vídeo só são gastos depois do 2.
- **Design:** (1) mapa de telas em texto; (2) uma tela-modelo; (3) o restante, seguindo a tela-modelo.
- **Código:** plano com níveis antes de qualquer mudança; revisão de cada subtarefa; commit só quando você pede.

### Economia
O que mais gasta tokens e créditos é refazer. Por isso: brief com critérios de aceite antes de produzir, aprovação do barato antes do caro, correção só da parte errada, e estado salvo em disco para retomar sem explorar tudo de novo. Toda geração na ElevenLabs passa por uma estimativa de custo antes. Detalhes em `core/economia.md`.

### O que fica no seu projeto
```
<projeto>/
  .ai/                     material de trabalho (pode ficar fora do git)
    BRIEF.md · STATUS.md · DECISIONS.md
    brand/                 marca: resumo, identidade, ids, prompts, logo, persona, mascote, templates de vídeo
    tarefas/<data>-<slug>/ planos do /plan-task
    design/<data>-<slug>/  briefs e handoffs do /design
    decks/ · campanhas/ · calendario/ · pecas/
  entregas/<data>-<slug>/  pacotes prontos para publicar (arquivos, legenda, checklist)
  docs/SPEC.md             spec do /new-project
```
Para deixar `.ai/` fora do git, acrescente-a ao `.gitignore` do projeto.

## Estrutura do repositório
```
skills/<nome>/SKILL.md        o fluxo da skill (curto)
skills/<nome>/references/     detalhes lidos só na etapa que usa
agents/<nome>.md              os agentes
core/                         regras comuns: entrevista, escala, orquestração, pasta .ai/,
                              economia, pipeline de mídia, marca, specs de plataformas
docs/                         guias de uso
install.sh                    instalador
```

### Escrevendo uma skill nova
- `SKILL.md` com `name`, `description` (até ~40 palavras: ela fica no contexto de toda sessão), `argument-hint` e `model`.
- O `SKILL.md` descreve só o fluxo; o detalhe vai para `references/`.
- Leia as regras comuns de `~/.claude/ai2/core/` em vez de repeti-las.
- Rode `./install.sh` para criar o link.

### Specs de plataformas
Medidas e limites de Instagram, TikTok, YouTube, Meta Ads e Google Ads ficam em `core/platform-specs/`, com a data em que foram conferidos. Quando a data passa de 60 dias, a skill confere de novo antes de produzir. Valores marcados com ⚠ divergem entre fontes e entram no checklist para você confirmar no app.

## Licença
[MIT](LICENSE): use, copie, modifique e distribua à vontade, mantendo o aviso de copyright e de licença.
