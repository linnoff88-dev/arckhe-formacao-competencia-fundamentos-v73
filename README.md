# O agente que faz (Formação Competência com Agentes · curso 1 de 15)

![ARCKHÉ AI](capa/capa.png)


Curso aberto e gratuito do ARCKHÉ AI, formato ARCKHÉ AI Learning v7.3: Claude Code no terminal, do zero. Sete aulas: chat × agente e o loop, instalar e abrir na pasta certa, permissões e a trava do `.env`, contexto e sessões, pedido com "pronto quando", explorar e planejar, e da documentação de uma API ao seu próprio comando.

- Plano, fontes e datas de conferência: `PLANO.md`.
- Kit (repo próprio, uma tag por aula): `~/projetos/formacao-competencia-fundamentos-kit` (remoto previsto: `linnoff88-dev/formacao-competencia-fundamentos-kit`).
- Estado: **local, não publicado** (aguardando revisão do Nei).

## O processo, do início ao fim

1. 🧠 Planejar as aulas e conferir os fatos na documentação oficial (tabela no `PLANO.md`, coluna "atualizado em").
2. 🧠 Montar o kit em `~/projetos/formacao-competencia-fundamentos-kit`; as tags `aula1`…`aula7` saem de `bash scripts/refazer-tags-kit.sh` rodado dentro do kit numa branch órfã.
3. 🧠 Escrever cada bloco que o aluno cola em `captura/blocos/<aula><letra>-<nome>.sh`.
4. ⚙️ Capturar as saídas reais 2× e comparar: `KIT_LOCAL=~/projetos/formacao-competencia-fundamentos-kit bash captura/capturar.sh` (5 blocos chamam `claude -p` pela assinatura; o `a7c-atalho` não é capturado porque mexe no `~/.local/bin`).
5. 🧠 Escrever as aulas em `conteudo/pt/aulas/*.json` com marcadores `@@bloco:x@@`, `@@saida:x@@`, `@@arquivo:aulaN:caminho@@` (guardar uma cópia com marcadores fora do repo).
6. ⚙️ Resolver os marcadores e conferir: `python3 ~/.claude/skills/formato-curso-v73/scripts/resolver-kit.py .` e `… --conferir`.
7. ⚙️ Imagens pelo Codex image_gen (assinatura): `bash scripts/imagens.sh` (capa V15 + cenas V18).
8. ⚙️ Gerar e validar: `python3 gerar.py && python3 validar.py --links`.
9. ⚙️ Conferir as telas: `node ~/.claude/skills/formato-curso-v73/scripts/conferir-tela.cjs .` (1366 e 390 px).
10. 🤖 Revisor independente (Agent novo), nota em `~/projetos/wifi/scripts/revisor-nota.py`.
11. 🧠 Publicar (só depois da revisão do Nei): commit + push dos dois repos, GitHub Pages da raiz da main.

## Mais no ARCKHÉ AI

- [Ficha deste curso](https://linnoff88-dev.github.io/arckhe-formacao-competencia-fundamentos-v73/cursos/395-formacao-competencia-com-agentes-1-o-agente-que-faz-pare-de-copiar-e-colar-v7-3/)
- [Guia: como aprender inteligência artificial](https://linnoff88-dev.github.io/arckhe-formacao-competencia-fundamentos-v73/aprender-inteligencia-artificial/)
- [Todos os cursos](https://linnoff88-dev.github.io/arckhe-formacao-competencia-fundamentos-v73/cursos/)