# Orquestração

## Papéis
- **Orquestrador (a skill, Opus):** entrevista, estratégia, plano, roteiro, copy e prompts. Delega a execução e revisa o que volta. Não escreve código de produção e não gera mídia diretamente, exceto se não tiver a ferramenta `Agent` (aí executa ele mesmo).
- **Executores:** `task-executor` (código), `video-producer` (gerar, montar, renderizar, empacotar) e `designer` (artboards no canvas do Claude Design).
- **Revisores:** `creative-reviewer` (somente leitura) confere toda peça e todo design antes de cada ponto de aprovação. Código: o orquestrador revisa o diff de cada tarefa; o PR inteiro, o `pr-reviewer`.

## Cartão de tarefa
O agente não vê a conversa: o cartão é a especificação inteira. Passe **caminhos de arquivo**, não o conteúdo deles.
```
## Tarefa <ID>: <título> · Nível <nível>
Pasta: <caminho absoluto do projeto ou da peça>
Leia: <lista curta de arquivos, por ex. .ai/brand/brand.md, STORYBOARD.md#cena-3>
Objetivo: <1–2 linhas>
Entrada: <ids de flow/nós/gerações, arquivos>
Saída esperada: <arquivos e onde ficam>
Decisões delegadas: <o que o agente pode decidir sozinho | nenhuma>
Critérios de aceite:
- [ ] ...
Verificação: <como provar que está pronto>
Não fazer: <limites; por ex. não gerar nada fora do storyboard, não repetir geração>
```

### Variação para código (`task-executor`)
```
## Tarefa tNN: <título> · Nível <nível>
Projeto: <caminho> · Leia: <AGENTS.md, docs/SPEC.md#seção, .ai/tarefas/<slug>/PLANO.md#tNN>
Objetivo: <1–2 linhas>
Arquivos: criar/alterar <lista> · Exemplo a imitar: <arquivo>
Design: <.ai/design/<slug>/HANDOFF.md#tela + slug do canvas e caminho do artboard> (se houver)
Decisões delegadas: <o que o executor pode decidir sozinho, com limites | nenhuma>
Critérios de aceite:
- [ ] ...
Verificação: <comando que prova que está pronto>
Não fazer: não commitar; não adicionar dependências fora de <lista>; não sair dos arquivos listados.
```

## Relatório do agente (formato fixo e curto)
```
Status: ✅ | ⚠️ parcial | ❌ bloqueado | ❓ dúvida
Feito: <1–3 linhas>
Arquivos/ids: <caminhos, flow_id, generation_ids>
Critérios: <✓/✗ cada um>
Créditos gastos: <se aplicável>
Atenção: <riscos, o que não foi verificado>
```
O agente nunca devolve o conteúdo dos arquivos, só onde eles estão.

## Revisão e escalada
1. O orquestrador confere o resultado real (o arquivo, a imagem, o snapshot), não só o relatório.
2. **Falha de especificação** (o cartão estava ambíguo): corrija o cartão e devolva ao **mesmo agente** com `SendMessage`, que já tem o contexto.
3. **Falha de capacidade:** suba um nível na escala e abra uma nova chamada com o cartão e o que deu errado.
4. **Terceira falha:** pare e leve ao usuário o diagnóstico e a recomendação.
5. **Corrija só a parte errada:** a cena, o trecho ou o arquivo com defeito. Nunca refaça a peça inteira.

## Paralelismo
Tarefas independentes, que não tocam os mesmos arquivos nem dependem uma da outra, vão em chamadas `Agent` na mesma mensagem.
