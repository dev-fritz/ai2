# Formatos de entrega e modelo do plano (/plan-task)

## Formato
| Formato | O que entrega | Recomende quando |
|---|---|---|
| **Código** | feature pronta, testada, no padrão do repositório | demanda clara, valor já validado |
| **Documento técnico** | RFC em `docs/rfcs/<slug>.md`: problema, opções, decisão, riscos, plano t01..tNN | decisão de arquitetura, muitas incertezas, precisa alinhar com o time |
| **Design** | telas e protótipo no canvas do Claude Design (`/design`) | UX indefinida, precisa validar com usuário ou cliente |
| **POC / spike** | código descartável e isolado que prova a hipótese técnica | dúvida de viabilidade (lib, performance, integração) |

## O que perguntar, por formato
- **Código:** objetivo e problema real, escopo (dentro e fora), critérios de aceite, casos de borda e erros, restrições (libs, compatibilidade, performance, segurança), UX ou API esperada, testes, migração e rollout.
- **Documento:** problema, restrições, opções conhecidas, quem decide.
- **POC:** a hipótese e o critério de "provado".
- **Design:** o que o `/design` perguntaria; passe o brief para ele.

## Modelo do resumo e do plano
```
## Resumo do entendimento
<objetivo em 2–4 frases>
**Formato:** código | documento | design | design → código | POC
**Escopo:** ... | **Fora do escopo:** ...
**Premissas:** ...
**Critérios de aceite (globais):**
- [ ] ...

## Plano
| ID  | Tarefa | Depende de | Nível | Modelo · effort |
|-----|--------|------------|-------|-----------------|
| t01 | ...    | —          | Baixa | sonnet · medium |
| t02 | ...    | t01        | Média | opus · medium   |

### t01 — <título>
- **Objetivo / Arquivos / Critérios de aceite / Verificação:** ...
```
