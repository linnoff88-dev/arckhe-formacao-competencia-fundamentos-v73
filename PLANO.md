# PLANO — O agente que faz (Formação Competência com Agentes · curso 1 de 15)

- Formato: ARCKHÉ AI Learning v7.3 (skill `formato-curso-v73`). Nada publicado (sem remote, sem push).
- Público: leigo a iniciante técnico que vai começar a usar o Claude Code no terminal.
- Promessa: sair do chat (você copia e cola) para o agente que faz (ele lê, muda, roda e confere), com segurança, e terminar com um comando seu, criado a partir da documentação de uma API.
- Kit: `~/projetos/formacao-competencia-fundamentos-kit` (tags `aula1`…`aula7`): projeto `padaria/` com um erro de propósito, `checar.py` que confere cada "pronto quando" sem modelo, API de treino local (`api-local/`) e CLI de referência.
- Sem API: o Claude Code roda pela assinatura (`claude -p` em 5 blocos de captura); a "API" da aula 7 é local, de treino, sem conta.

## Aulas

| # | aula (slug) | objetivo | diagrama (fluxo) | prática / "pronto quando" | aula-fonte | atualizado em |
|---|---|---|---|---|---|---|
| 1 | agente-que-faz | escolher entre chat, cowork e code e reconhecer o loop contexto → ação → verificação | chat (você copia e cola) × code (ele age) + o loop com volta | 4 tarefas suas classificadas → `checar.py aula1` OK | 003, 004, 005 | 07/12/2026 (loop oficial em 3 fases; Cowork = trabalho com arquivos no app, sem terminal) |
| 2 | instalar | instalar o Claude Code, entrar e abrir na pasta do projeto, nunca na pasta pessoal | instalar → `claude --version` → login → `cd` → `claude` | `checar.py ambiente` e `checar.py pasta` OK; 1ª pergunta respondida | 006 (+ lacuna: instalação, Windows) | 07/12/2026 (instalador nativo, Windows PowerShell/CMD/WSL, requisitos, planos com Claude Code, `claude doctor`) |
| 3 | permissoes | escolher o modo de permissão certo e travar o que o agente não pode ler | pedido → regra deny? → modo → age/pergunta/recusa | `checar.py aula3` OK e `claude -p … | checar.py negado` OK | 004, 006 (corrige o atalho "yolo"/sudo) | 07/12/2026 (modos default/acceptEdits/plan/auto/dontAsk/bypassPermissions; terminal começa em auto desde a v2.1.283; `-p` começa em Manual; `Read(./.env)` no deny) |
| 4 | contexto | trabalhar uma tarefa por sessão, ver o contexto e retomar pelo nome | sessão nova → tarefa → `/context` → cheia? `/compact` · tarefa nova? `/clear` | sessão `estoque-acabando` reaberta com `claude --resume` | 004 | 07/12/2026 (`/context`, `/compact`, auto-compactação, `/clear`, `/rename`, `-n`, `--resume`, `Esc`, `Esc Esc`/`/rewind`, `!`, `@`; números de "context rot" e zonas 60/80 % ficaram fora: sem fonte oficial) |
| 5 | pronto | pedir resultado com "pronto quando" e ver o agente provar com teste | pedido → contexto → ação → testes passam? não: de novo | `checar.py aula5` → "6 testes passaram" | 004, 005 | 07/12/2026 (`--permission-mode acceptEdits`, `--allowedTools "Bash(...)"` no `-p`) |
| 6 | explorar | pedir inventário e plano antes de mudar, e conferir que o plano não mexeu em nada | explorar → inventário → plano (modo plan) → aprova? → constrói | `checar.py aula6` OK e `checar.py intacto` OK | 004 (lei "explore antes") | 07/12/2026 (modo plan só lê; Shift+Tab; `/plan`) |
| 7 | cli | transformar a documentação de uma API num comando seu e testar numa sessão limpa | escada API → CLI → MCP → skill + prompt de 3 partes → teste limpo | `checar.py aula7 meu-cli/padaria` OK; atalho em `~/.local/bin`; linha-gatilho no CLAUDE.md do projeto; skill de 3 linhas | 007, 008 | 07/12/2026 (skills em `.claude/skills/<nome>/SKILL.md`, descrição no contexto e corpo só quando usada; MCP com tool search por padrão; `~/.local/bin` é onde o instalador nativo põe o `claude`) |

Aulas-fonte 000–002 (mapa da comunidade, capa de módulo, conselho de estudo) não viram aula: o conselho "uma aula por vez, aplicando num projeto pequeno" está no "Para quem é" e no kit.

## Corrigido em relação à fonte
- Atalho que abre em `bypassPermissions` ("yolo") e sudo para o symlink: saíram. Aula 3 ensina os modos com risco; `bypassPermissions` só em contêiner/VM isolada (doc oficial). Symlink em `~/.local/bin`, sem sudo.
- Loop com três nomes diferentes: unificado nas 3 fases oficiais (reunir contexto, agir, verificar).
- "7 ferramentas" × ~20: a aula 1 mostra as principais por função e manda conferir a lista atual em `/help` e na doc; não cita número.
- Números sem fonte (context rot em 256k, zonas 60/80 %, queda de 99,7 % no preço) ficaram fora; o curso ensina a olhar o `/context`.
- Lacunas cobertas: instalação e login (aula 2), Windows (aula 2), modos de permissão (aula 3), credencial fora do texto e do git (aulas 3 e 7).
- Exemplos novos (padaria, API de treino local); nada dos exemplos da fonte.

## Verificação (07/12/2026, docs oficiais em code.claude.com/docs)
setup (instalação, requisitos, autenticação, `claude doctor`), permission-modes, interactive-mode, commands, cli-reference, settings (deny `Read(./.env)`), skills, mcp (tool search), tools-reference, checkpointing, memory, how-claude-code-works (loop), best-practices. Versão local usada nas capturas: Claude Code 2.1.337.

## Revisão 1 (07/12/2026, nota 6 → correções)
- Aula 2 ganhou "Abra o terminal" (Mac, Windows pelo WSL, Linux) e "Prepare o computador". Conferido em 07/12/2026: Apple Support "Open or quit Terminal on Mac" (Spotlight → Terminal); Microsoft Learn "Install WSL" (`wsl --install` no PowerShell como administrador, reiniciar, criar usuário e senha no Ubuntu); git-scm "Installing Git" (no macOS, `git --version` oferece as Command Line Tools); docs.python.org "Using Python on macOS" (as Command Line Tools trazem um `python3`). No Windows o curso recomenda um caminho só: WSL + Ubuntu.
- Limite da trava (permissions, 07/12/2026): `Read(./.env)` vale para as ferramentas de leitura e para comandos que o Claude Code reconhece no Bash (`cat`, `head`, `tail`, `sed`), não para o mesmo arquivo aberto por outro programa. A aula 3 diz isso com todas as letras.
- `--permission-mode manual` (cli-reference, 07/12/2026): alias de `default`, desde a v2.1.200; o `--help` lista `manual`.
- Kit: `checar.py negado` reprova JSON de erro, sem `result` ou sem `.env`; `servidor.py` apaga o `url.txt` ao subir e ao parar (Ctrl+C ou `kill`); `checar.py aula7` usa um endereço temporário (não mexe no `url.txt` do aluno) e responde FALTA com `chmod +x` em vez de traceback; `aula4-sessao.md` com comentários em linhas próprias; `aula7-teste-limpo.md` chama `meu-cli/padaria` pelo caminho.
- A resposta capturada da aula 2 cita `pedidos.py:20` (o modelo errou o número): a aula mantém a captura real e avisa que é a linha 19.

## Revisão 2 (07/12/2026, aprovado, nota 8 → sugestões aplicadas)
- Conferido em 07/12/2026: `wsl --install` exige Windows 10 versão 2004 (build 19041)+ ou Windows 11 (Microsoft Learn, Install WSL); login sem navegador: apertar `c` copia o endereço (code.claude.com/docs/en/troubleshoot-install).
- Imagem da página inicial refeita como "o carteiro"; imagem da aula 7 refeita com o notebook visível. Bloco `until` da aula 7 com limite de 10 s. Quizzes: certas 6/7/8/7 nas quatro posições. MCP de verdade fica para o curso 8 (api-e-mcp).
