# Protocolo de entrevista

Toda skill que entrevista o usuário segue este protocolo.

## Regras
1. **Primeiro o contexto.** Antes de perguntar, leia o que já existe: `.ai/BRIEF.md`, `.ai/brand/brand.md`, `.ai/STATUS.md`, o `AGENTS.md` do projeto e os arquivos citados. Só pergunte o que esses arquivos não respondem.
2. **Uma pergunta por vez,** sempre com opções concretas. A opção recomendada vem primeiro, marcada "(Recomendado)", com o porquê em uma linha. Use `AskUserQuestion`, ou texto quando a pergunta for aberta.
3. **Perguntas independentes.** Quando duas ou três perguntas não dependem uma da outra, podem ir juntas no mesmo `AskUserQuestion` (no máximo 4).
4. **Cada pergunta se apoia nas respostas anteriores.** Não repita perguntas. Quando houver um padrão óbvio, assuma o padrão e registre como premissa em vez de perguntar.
5. **Hora de parar:** quando nenhuma resposta nova mudaria o que vai ser entregue.

## Modos
- **Completo:** usado quando não existe brief nem marca, ou num projeto novo. Cobre objetivo, público, escopo, restrições e critérios de aceite.
- **Enxuto:** usado quando a marca e o contexto já existem. Pergunta só o que é específico desta peça ou tarefa (em geral de 1 a 3 perguntas).
- O modo é escolhido sozinho pelo que existe em disco. Diga ao usuário em uma linha qual modo vai usar.

## Fim da entrevista
Grave o resultado antes de seguir, para nenhuma etapa depender da memória da conversa:
- Projeto ou tarefa: `.ai/BRIEF.md`
- Peça de mídia: `.ai/pecas/<AAAA-MM-DD>-<slug>/BRIEF.md`

Formato do brief:
```
# <título>
Objetivo: <1-2 frases>
Público: ...
Formato e canal: ...
Mensagem principal e CTA: ...
Restrições: ...
Premissas: <o que foi assumido sem perguntar>
Critérios de aceite:
- [ ] ...
```
Os critérios de aceite são o que mais evita retrabalho: todo agente e todo revisor confere contra eles.
