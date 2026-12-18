# Ramos do interrogatório e modelo da spec (/new-project)

Pule os ramos que não se aplicam ao formato e aprofunde os que se ramificam.

1. **Produto:** problema, público, a jornada principal de ponta a ponta, métrica de sucesso.
2. **Formato da entrega** (logo depois do ramo 1):

   | Formato | O que entrega | Recomende quando |
   |---|---|---|
   | **MVP em código** | projeto rodando, testado, documentado | ideia validada, precisa de usuários reais |
   | **Documento (spec/PRD)** | `docs/SPEC.md` completo: visão, jornadas, escopo, modelo de dados, arquitetura e stack recomendadas, riscos, roadmap e plano | precisa alinhar, orçar, captar ou decidir antes de construir |
   | **Design** | telas mobile/desktop e protótipo no canvas do Claude Design (`/design`) | validar UX com usuários, cliente ou investidor antes de codar |
   | **POC em código** | protótipo descartável só da jornada principal, sem auth, testes, CI e deploy | dúvida de viabilidade técnica ou demo rápida |

   MVP ou POC com interface: **ofereça** (não imponha) "Direto para o código (Recomendado)" / "Design primeiro, depois código". Recomende design primeiro só quando a UX for o maior risco.
3. **Escopo:** funcionalidades dentro (lista fechada), fora (pós-MVP), entidades e relações, regras de negócio e casos de borda.
4. **Tipo de aplicação:** web app, API, CLI, mobile, desktop, lib, bot, worker.
5. **Stack:** linguagem, framework, runtime e gerenciador, UI, estado, banco e migrações, auth, integrações (APIs, pagamentos, e-mail, IA), filas. Se houver `references/agents-md/<stack>/AGENTS.md`, proponha usar. Em Documento, só recomendação; em Design, só o que define nomes de tokens e componentes.
6. **Qualidade:** testes, lint e format, tipagem estrita, erros e logs (pule em POC, Documento e Design).
7. **Ambiente e entrega:** nativo ou Docker, variáveis e segredos, deploy, CI (pule em POC e Design).
8. **Repositório:** nome, destino (padrão `./<nome>`), single app ou monorepo, licença, idioma de código e docs, repositório remoto.

## Modelo da especificação e do plano
```
## Especificação — <nome>
**Formato:** MVP | Documento | Design | POC | Design → MVP | Design → POC
**Visão:** <2–3 frases>
**Jornada principal:** 1. ... 2. ... 3. ...
**Funcionalidades:** ...        **Pós-MVP:** ...
**Modelo de dados:** <entidades e relações>
**Stack:** <linguagem · framework · DB · auth · testes · lint · deploy>
**Premissas assumidas:** ...
**Definição de pronto:**
- [ ] projeto sobe com um comando documentado
- [ ] jornada principal funciona de ponta a ponta
- [ ] testes e lint passam                       (só MVP)
- [ ] README com setup, comandos e variáveis de ambiente

## Plano
| ID  | Tarefa | Depende de | Nível | Modelo · effort |
|-----|--------|------------|-------|-----------------|
| t00 | Design no canvas (/design) | — | — | orquestrado pela skill |
| t01 | Scaffold + tooling (lint, format, testes, .gitignore, .env.example) | — | Média-alta | opus · high |
| t02 | ... | t01 | Baixa | sonnet · medium |

### t01 — <título>
- **Objetivo / Arquivos / Critérios de aceite / Verificação:** ...
```
