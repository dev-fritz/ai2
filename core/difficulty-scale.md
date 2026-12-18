# Escala de dificuldade

Define o modelo e o effort de cada delegação. Escolha o **nível mais baixo que resolve com folga**.
O orquestrador das skills é Opus por padrão. Fable só no `/new-project` e nos níveis Alta-complexa e Complexa.

## Código (`task-executor`)
| Nível | Modelo · effort | Quando |
|---|---|---|
| Baixa | sonnet · medium | mecânico, com padrão pronto para copiar, 1–2 arquivos |
| Média-baixa | sonnet · high | lógica simples e bem especificada, sem decisões a tomar |
| Média | opus · medium | regra de negócio localizada com casos de borda |
| Média-alta | opus · high | fatia vertical de uma feature, refatoração em vários arquivos, scaffold |
| Alta | opus · xhigh | auth, segurança, pagamentos, concorrência, bug de causa desconhecida |
| Alta-complexa | fable · medium | decisões de arquitetura, contratos públicos, integração mal documentada |
| Complexa | fable · high | problema aberto de ponta a ponta, redesenho de arquitetura |

## Criação (`video-producer`)
| Nível | Modelo · effort | Quando |
|---|---|---|
| Mecânica | haiku · medium | empacotar, renomear, checklist, UTMs, exportar tamanhos com comando pronto |
| Baixa | sonnet · medium | gerar frames-chave e cenas com prompts já escritos no storyboard; baixar os arquivos |
| Média-baixa | sonnet · high | montar no HyperFrames a partir de um template da marca, legendas, trilha |
| Média | opus · medium | montagem com motion próprio, fala sincronizada da persona, sincronizar áudio e cortes |
| Média-alta | opus · high | criar os templates da marca, peça com várias cenas e transições novas |
| Alta | opus · xhigh | consistência de personagem que continua falhando, pipeline novo |

## Design (`designer`)
| Nível | Modelo · effort | Quando |
|---|---|---|
| Baixa | sonnet · medium | trocar texto, cor ou imagem em artboards existentes |
| Média-baixa | sonnet · high | telas novas seguindo uma tela-modelo aprovada; versão desktop de telas prontas |
| Média | opus · medium | tela-modelo (a primeira, que fixa a linguagem); landing page |
| Média-alta | opus · high | protótipo navegável com vários fluxos; design system novo a partir de código |
| Alta | opus · xhigh | sistema grande de telas com muitos estados e componentes compartilhados |

Roteiro, copy e prompts de geração **não são delegados**: o orquestrador escreve, porque dependem de julgamento e da voz da marca.

## Regras
- Na chamada: `Agent {subagent_type, model, effort, prompt: <cartão>}`.
- Se metade do plano está em Alta ou acima, as tarefas estão grandes demais: quebre mais.
- A regra de escalada quando um agente falha está em `orchestration.md`.
