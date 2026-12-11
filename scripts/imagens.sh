#!/usr/bin/env bash
# Gera as imagens do curso pelo Codex image_gen (assinatura), uma por vez. Uso: imagens.sh [nome ...]
# Capa no padrão V15 (capa do Terminal como referência); cenas no padrão V18 (publicidade de impacto, um herói, luz de estúdio).
set -u
export PATH="$HOME/.npm-global/bin:$PATH"
CURSO=~/projetos/formacao-competencia-fundamentos-v73
TMP=${IMG_TMP:-/tmp/claude-1000/s/763842393399/scratchpad/formacao-competencia-fundamentos-img}
REF=~/projetos/do-chat-ao-agente-terminal-v72/assets/img/capa.jpg
mkdir -p "$TMP" "$CURSO/assets/img/hero"
BASE="Fotografia publicitária de campanha de tecnologia: UM herói grande e claro em close ou plano médio, num momento de ação; luz de estúdio limpa e forte com contraluz branca recortando o herói; alto contraste, pretos profundos, nitidez de produto; fundo grafite simples que não compete; acento amarelo #FACC15 em um único detalhe; cor de tema rosa-coral #FB7185 em luz de recorte ou num objeto. PROIBIDO: tom retrô, banho âmbar ou sépia, luz de abajur, mesa de madeira à noite, granulado, holograma, cérebro de rede neural, circuito genérico, engrenagem, robô. Pessoas: brasileiros de 35 a 55 anos, de frente, expressão de conquista, mãos naturais. SEM nenhum texto, letra, número ou logotipo; telas de computador com interface simplificada e desfocada, sem palavras legíveis."
declare -A P
P[capa]="Capa de curso no MESMO estilo da imagem anexada (siga a composição, a luz e a tipografia dela): foto calma e escura, luz neutra; à direita, um notebook aberto numa bancada escura, a tela com um terminal escuro DESFOCADO (sem texto legível) e um pequeno brilho rosa-coral; espaço vazio à esquerda. No terço esquerdo, desenhado dentro da arte: uma linha pequena em caixa alta cinza 'CURSO 1 DE 15 · 7 AULAS'; o título em serifa branca, grande, em duas linhas: 'O agente' e 'que faz'; abaixo, uma linha de apoio em sem serifa cinza clara: 'Claude Code no terminal, do zero'; embaixo, 'ARCKHÉ AI' em branco com o ponto em amarelo. Sem letra grande amarela, sem brilho, sem neon. Exatamente esses textos, sem erro de grafia; nenhum outro texto."
P[inicio]="O carteiro cansado: uma mulher brasileira de uns 45 anos, de frente, segurando nas duas mãos uma pilha de folhas de papel impresso que ela carrega de uma tela de chat (à esquerda, um monitor com balões de conversa sem texto legível) para um notebook (à direita, com um terminal escuro); uma seta amarela tracejada no ar liga uma tela à outra passando pelas mãos dela; expressão de cansaço com leve ironia; contraluz rosa-coral recortando o cabelo; luz de estúdio; fundo escuro limpo."
P[agente-que-faz]="Close de duas mãos de um homem brasileiro de uns 40 anos soltando o mouse e se afastando do teclado, enquanto na tela grande à frente várias janelas de arquivos se abrem e se organizam sozinhas (interface desfocada, sem texto); contraluz rosa-coral na borda da tela; um post-it amarelo em branco na moldura."
P[instalar]="Homem brasileiro de uns 50 anos, de frente, digitando num notebook com expressão concentrada e satisfeita; na tela, uma janela de terminal escura e desfocada com uma barra de progresso concluída; um cabo USB-C amarelo ao lado; contraluz branca."
P[permissoes]="Close de uma mão de mulher brasileira empurrando de volta uma pasta de papel pardo com um cadeado de metal amarelo fechado sobre ela, por cima de uma mesa preta; do outro lado, uma mão de robô branco estilo humanoide recua, parada; um X vermelho grande pintado no tampo, perto do cadeado; contraluz branca dura recortando as mãos; nitidez de produto."
P[contexto]="Close de um celular moderno com a barra de bateria grande na tela, desenhada como faixa colorida sem números, ao lado de um notebook desfocado; uma mão de mulher brasileira segurando o celular; luz de estúdio; detalhe amarelo na capa do celular; contraluz rosa-coral."
P[pronto]="Mulher brasileira de uns 38 anos, de frente, erguendo o punho em comemoração diante de um monitor onde uma lista de verificação aparece toda marcada em verde (sem texto legível, só os tiques); contraluz branca; um marcador amarelo na mesa."
P[explorar]="Homem brasileiro de uns 45 anos, de frente, inclinado sobre uma grande folha branca presa numa mesa de luz, desenhando um diagrama de caixas e setas com caneta preta (sem palavras); luz de estúdio forte, contraluz branca; uma régua amarela."
P[cli]="Homem brasileiro de uns 45 anos, sentado de frente atrás de uma mesa escura; à ESQUERDA da foto, bem iluminado e inteiro no quadro (sem cortar nas bordas), um notebook aberto virado 3/4 para a câmera com a tela clara o bastante para ver uma janela de terminal escura e uma única linha curta destacada em amarelo; na mão direita dele, à direita da foto, um livreto de manual aberto (linhas sem texto legível); uma seta amarela grande desenhada no ar vai do manual até a tela do notebook; o notebook ocupa pelo menos um quarto da imagem e fica longe da borda; contraluz rosa-coral; luz de estúdio."
ordem=(capa inicio agente-que-faz instalar permissoes contexto pronto explorar cli)
[ $# -gt 0 ] && ordem=("$@")
for n in "${ordem[@]}"; do
  if [ "$n" = capa ]; then dest="$CURSO/assets/img/capa.jpg"; W=1400; H=788; anexo=(-i "$REF"); extra=""
  else dest="$CURSO/assets/img/hero/$n.jpg"; W=1536; H=1024; anexo=(); extra=" ${BASE}"; fi
  [ -s "$dest" ] && [ $# -eq 0 ] && { echo "pula $n"; continue; }
  d="$TMP/$n"; rm -rf "$d"; mkdir -p "$d"
  for t in 1 2; do
    (cd "$d" && printf '%s\n' "Use a ferramenta image_gen para gerar UMA imagem em formato paisagem: ${P[$n]}${extra} Salve o arquivo final como arte.png nesta pasta e responda só OK." \
      | timeout 900 codex exec --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox "${anexo[@]}" -o resposta.txt - >log.txt 2>&1)
    f=$(ls -t "$d"/*.png 2>/dev/null | head -1)
    if [ -n "$f" ]; then
      python3 - "$f" "$dest" "$W" "$H" <<'PY'
import sys
from PIL import Image
src, dst, W, H = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
im = Image.open(src).convert("RGB")
r = max(W / im.width, H / im.height)
im = im.resize((round(im.width * r), round(im.height * r)), Image.LANCZOS)
l, t = (im.width - W) // 2, (im.height - H) // 2
im.crop((l, t, l + W, t + H)).save(dst, quality=88)
PY
      echo "OK $n (tentativa $t)"; break
    fi
    echo "falhou $n tentativa $t: $(tail -n 3 "$d/log.txt" | tr '\n' ' ')"
  done
done
echo "FIM imagens"
