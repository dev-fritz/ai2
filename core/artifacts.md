# Arquivos do projeto (`.ai/`)

Cada projeto (um produto, um cliente, uma marca) tem a própria pasta `.ai/`. É o que permite várias marcas sem misturar e retomar o trabalho sem explorar tudo de novo.

```
<projeto>/
  .ai/
    BRIEF.md              objetivo do projeto e critérios de aceite
    STATUS.md             onde parou e qual é o próximo passo (atualizar ao fim de cada etapa)
    DECISIONS.md          decisões do projeto, numeradas (D01, D02...)
    brand/
      brand.md            RESUMO de 1 página: o que os agentes leem
      BRAND.md            identidade completa: posicionamento, tom, visual, regras
      ids.json            voice_id, brand_kit_id, artifact do design system, modelos preferidos
      prompts.md          prompts que funcionaram (persona, cenas, estilos)
      logo/               logo em SVG e PNG, nas versões clara e escura
      persona/            (opcional)
        persona.md        ficha da persona: aparência, roupa, jeito de falar, frases
        refs/             imagens de referência (frente, 3/4, perfil, corpo, expressões)
      mascote/            (opcional) mascote.md + refs/, mesmo formato da persona
      video-kit/          templates do HyperFrames: abertura, legenda, lower third, card de CTA
    tarefas/<AAAA-MM-DD>-<slug>/   (/plan-task) BRIEF.md · PLANO.md · STATUS.md
    design/<AAAA-MM-DD>-<slug>/    (/design) BRIEF.md · STATUS.md · HANDOFF.md (link do canvas, telas, tokens, estados)
    decks/<AAAA-MM-DD>-<slug>/     (/deck) BRIEF.md · ROTEIRO.md · STATUS.md
    campanhas/<AAAA-MM-DD>-<slug>/ (/campaign) BRIEF.md · CAMPANHA.md · STATUS.md
    calendario/<AAAA-MM>/          (/calendar) CALENDARIO.md · calendario.csv
    pecas/<AAAA-MM-DD>-<slug>/
      BRIEF.md · ROTEIRO.md · STORYBOARD.md · CUSTOS.md · STATUS.md · REVIEW.md
      frames/             frames-chave: todas as variações (cenaNN-vK.png); a escolhida fica no STATUS.md
      media/              cenas, narração e trilha baixadas
      video/              projeto HyperFrames da peça
  entregas/<AAAA-MM-DD>-<slug>/
    <arquivos finais por formato>
    LEGENDA.md · CHECKLIST.md
```

## Regras
- Um arquivo existe uma vez só. Os outros apontam para ele pelo caminho, sem copiar o conteúdo.
- O `STATUS.md` da peça diz em que ponto de aprovação ela está e lista os ids da ElevenLabs (flow_id e generation_ids escolhidos), para retomar em outra sessão sem perder nada.
- O `ids.json` guarda só identificadores, nunca chaves de API ou senhas.
- Entregáveis de código ficam no próprio repositório: `docs/SPEC.md` (`/new-project`) e `docs/rfcs/<slug>.md` (documento técnico do `/plan-task`).
- `entregas/` é a única pasta pensada para quem vai publicar. O resto é material de trabalho.
