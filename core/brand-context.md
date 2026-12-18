# Contexto de marca

Toda skill criativa carrega a marca assim:

1. **Confirme a marca.** A marca é a da pasta do projeto atual (`.ai/brand/`). Diga em uma linha qual marca está ativa, para nunca produzir com a marca errada.
2. **Sem marca:** se `.ai/brand/brand.md` não existir, ofereça rodar `/brand` antes. Uma peça avulsa sem marca só sai se o usuário pedir explicitamente, e nesse caso é registrada como premissa no brief.
3. **Leia só o resumo:** `brand/brand.md` (1 página) e `brand/ids.json`. O `BRAND.md` completo só é lido para decidir algo que o resumo não cobre.
4. **Persona:** passe aos agentes o caminho de `brand/persona/persona.md` e das imagens em `brand/persona/refs/`, nunca o conteúdo delas.
5. **Prompts:** antes de escrever um prompt novo, veja se `brand/prompts.md` já tem um parecido que funcionou.
6. **Idioma:** PT-BR, a menos que o brief peça outro. Uma versão em outro idioma adapta o roteiro e o CTA e refaz a narração e a fala sincronizada com o mesmo `voice_id`.
