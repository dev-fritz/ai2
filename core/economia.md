# Economia de tokens e créditos

O que mais gasta é o retrabalho. As regras estão em ordem de impacto.

## 1. Errar menos
- Brief com critérios de aceite antes de qualquer produção (`interview.md`).
- Aprovar o barato antes do caro: texto, depois imagem, depois vídeo (`media-pipeline.md`).
- Corrigir só a parte errada: a cena, o trecho ou o arquivo. Num artifact, editar o trecho em vez de republicar tudo.
- Feedback do usuário vira uma lista por item ("cena 2: trocar fundo"). O agente refaz só esses itens.
- Falha de especificação volta para o mesmo agente (`SendMessage`), que já tem o contexto.
- O `creative-reviewer` confere antes do usuário ver.

## 2. Carregar só o necessário
- A descrição de cada skill tem no máximo ~40 palavras, porque fica no contexto de toda sessão.
- O SKILL.md descreve só o fluxo. Os detalhes ficam em `references/` e são lidos na etapa que usa.
- Os agentes leem `brand/brand.md` (o resumo), nunca a pasta `brand/` inteira.
- O estado fica em disco (`STATUS.md`, `STORYBOARD.md`, `ids.json`). Para retomar, leia esses arquivos; não explore de novo.
- Busca ampla vai para o subagente `Explore` (sonnet), que devolve só a conclusão.
- Relatórios de agente seguem o formato curto de `orchestration.md`.

## 3. Modelo certo
- O mecânico vai para haiku ou sonnet; julgamento fica com Opus; Fable só onde for indispensável (`difficulty-scale.md`).

## 4. Reaproveitar
- O `video-kit/` da marca e os blocos do `hyperframes-registry` vêm antes de qualquer construção do zero.
- `brand/prompts.md`: todo prompt que funcionou é anotado e reaproveitado na próxima peça.

## 5. Sessão
- Uma peça ou tarefa por sessão. Ao terminar, o estado fica salvo em disco e o usuário pode rodar `/clear`.
- Avise o usuário quando a sessão ficar longa e o trabalho puder continuar limpo a partir do `STATUS.md`.

## Créditos da ElevenLabs
- Toda geração passa antes por `estimate_only: true`, e o custo vai para o `CUSTOS.md` da peça.
- Nunca repita uma chamada de geração para "tentar de novo": cada chamada cobra outra vez. Ajuste o prompt antes de gerar de novo, e só depois de mostrar o resultado ruim ao usuário.
- Deixe `generations_count` no padrão da ferramenta (a regra é do conector).
