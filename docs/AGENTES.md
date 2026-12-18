# Guia dos agentes

Os agentes são chamados pelas skills, não por você. Cada um recebe um **cartão de tarefa** autocontido (não vê a conversa), executa só aquilo e devolve um relatório curto. A skill escolhe o modelo e o esforço de cada chamada pela escala de dificuldade (`core/difficulty-scale.md`); o modelo no arquivo do agente é só o padrão.

| Agente | Chamado por | Ferramentas | Padrão |
|---|---|---|---|
| `task-executor` | `/plan-task`, `/new-project` | Bash, leitura e edição de arquivos, web, leitura do canvas | sonnet · medium |
| `designer` | `/design`, `/deck`, `/landing` | todas (precisa criar e editar no canvas) | sonnet · medium |
| `video-producer` | `/video`, `/image`, `/brand` e as de marketing | todas (ElevenLabs, HyperFrames, ffmpeg) | sonnet · medium |
| `creative-reviewer` | skills criativas e de design | só leitura: arquivos, Bash para inspeção, leitura do canvas | opus |
| `commit-pr` | você, ao pedir commit ou PR | Bash, Read | — |
| `pr-reviewer` | você, ao pedir revisão de PR | Bash, Read | — |

## `task-executor`
Escreve o código de **uma** subtarefa do plano.
- Mexe só nos arquivos do cartão; se precisar de outro, para e explica.
- Segue o padrão do código ao redor, o `AGENTS.md`/`CLAUDE.md` do projeto e o arquivo de exemplo indicado.
- Decide sozinho só o que o cartão delegou; qualquer outra dúvida volta com 2–3 opções.
- Com design, lê o `HANDOFF.md` e o código das telas no canvas, e traduz para a stack do projeto.
- Não commita, não instala dependência fora da lista, não desativa testes.
- Roda a verificação do cartão e reporta o resultado real, mesmo que falhe, e sugere ajustar o nível se a tarefa era mais fácil ou mais difícil do que parecia.

## `designer`
Cria e edita artboards no canvas do Claude Design (tipo Design) e slides (tipo Slides).
- Canvas novo: cria pelo tipo indicado no cartão. Existente: trabalha no mesmo, nunca cria outro.
- Instala e usa o design system da marca; não inventa cores, fontes nem espaçamentos.
- Usa os textos do cartão palavra por palavra; o que faltar vira `[PLACEHOLDER]`.
- Antes de editar, relê a tela: você pode ter mudado algo à mão, e a edição é mantida.
- O canvas nasce privado e não é compartilhado.

## `video-producer`
Executa um cartão de produção de mídia.
- Gera imagens, cenas, voz e lip sync na ElevenLabs, sempre com estimativa de custo antes e sem repetir gerações para "tentar de novo".
- Captura o produto real quando o cartão pede.
- Baixa os resultados, monta e renderiza no HyperFrames, nivela o áudio e empacota a entrega.
- Não escreve roteiro, copy nem prompts: isso vem pronto no cartão.

## `creative-reviewer`
Revisor somente leitura, chamado antes de cada ponto de aprovação.
- Confere contra o brief, o storyboard, o resumo da marca e as referências da persona ou do mascote.
- Em mídia: persona consistente, marca, medidas e área segura, legibilidade, gancho e CTA, defeitos de IA, áudio.
- Em design: textos do brief, design system, hierarquia, contraste, alvos de toque, estados, texto estourando.
- Devolve `APROVADO`, `APROVADO COM RESSALVAS` ou `REPROVADO`, com achados por severidade e a correção de cada um.

## `commit-pr`
Versiona alterações que já existem.
- Separa as mudanças em commits atômicos no padrão Conventional Commits, no idioma do histórico do repositório.
- Não adiciona assinatura do Claude nos commits.
- Faz push da branch e abre o PR com descrição completa via `gh`.
- Não escreve código, não faz merge, rebase nem force-push.

## `pr-reviewer`
Revisão criteriosa de um PR ou branch, somente leitura.
- Bugs de lógica, casos de borda, segurança, concorrência, performance, contratos de API, breaking changes, testes e padrões do repositório.
- Cada achado com `arquivo:linha`, severidade e sugestão de correção.
- Só comenta no PR se você pedir.

## Cartão de tarefa e relatório
O formato está em `core/orchestration.md`. Resumo:
```
## Tarefa <ID>: <título> · Nível <nível>
Pasta · Leia · Objetivo · Entrada · Saída esperada · Decisões delegadas
Critérios de aceite · Verificação · Não fazer
```
```
Status: ✅ | ⚠️ parcial | ❌ bloqueado | ❓ dúvida
Feito · Arquivos/ids · Critérios · Créditos gastos · Atenção
```
Se o resultado falha por especificação, o cartão é corrigido e volta ao mesmo agente; por capacidade, sobe um nível; na terceira falha, a skill traz o diagnóstico para você.
