# Loja da Prix — pacote PWA (instalável no iPhone)

Loja virtual de discos de vinil em preto com detalhes em amarelo mostarda:
catálogo **em grade** (2 discos por linha no celular, 3 no tablet, 4 no computador, como na versão original), valores, prévia de 30 segundos de todas as faixas de cada disco,
carrinho e função de adicionar álbum baixando automaticamente capa da frente,
capa do verso e descrição.

## O que tem nesta pasta

| Arquivo | Para que serve |
|---|---|
| `index.html` | A loja em si (HTML/CSS/JS num arquivo só) |
| `manifest.json` | Configuração PWA: nome **Loja da Prix**, cores pretas, `display: standalone` e os ícones |
| `sw.js` | Service Worker básico: guarda a página e os ícones para abrir rápido e funcionar offline depois da primeira visita |
| `icons/icon-192.png` e `icons/icon-512.png` | Ícones PWA (disco de vinil preto com rótulo amarelo mostarda) |
| `icons/icon-maskable-192.png` e `icons/icon-maskable-512.png` | Ícones "maskable" (Android recorta sem cortar o disco) |
| `icons/apple-touch-icon.png` | Ícone de 180×180 que o iPhone usa na Tela de Início |
| `icons/icon.svg` | Mesmo disco em vetor (texto): é o ícone que sobe pelo conector do GitHub, que só envia arquivos de texto |
| `.nojekyll` | Arquivo vazio que faz o GitHub Pages servir a pasta do jeito que está |

## ⚠️ Antes de presentear: precisa de um endereço público (HTTPS)

Do jeito que está, estes arquivos estão só no computador. Para a Prix abrir a
loja e instalar no iPhone dela, a pasta precisa estar publicada num endereço
público com **HTTPS** — por exemplo, no **GitHub Pages** da conta do Thiago
(a mesma onde já está a página do DooServ), num repositório novo tipo
`loja-da-prix`. O endereço ficaria parecido com
`https://dooserv.github.io/loja-da-prix/` (ou outro nome que ele escolher).

**O Thiago autorizou publicar pelo GitHub** (de novo em 2026-12-18, já com a
versão em grade), mas o conector não cria repositório — tentativa refeita
nessa data, GitHub recusou com erro 403 "Resource not accessible by
integration" — nem ativa o GitHub Pages. O pacote está pronto; faltam
estes cliques dele:

1. No GitHub, **+ → New repository**: nome **`loja-da-prix`**, **Public**, criar.
2. Garantir que o app do Muse tem acesso a esse repositório (selecionar
   **todos os repositórios** no cartão de seleção, ou incluir o `loja-da-prix`).
3. Avisar o Doo, que sobe os arquivos de texto (`index.html`, `manifest.json`,
   `sw.js`, `icons/icon.svg`, `.nojekyll`, este LEIA-ME).
4. Os ícones **PNG** não sobem pelo conector (ele só envia texto): subir a
   pasta `icons/` arrastando os PNGs na página do repositório
   (**Add file → Upload files**). Sem eles, a loja instala com o ícone em
   vetor no Android e com uma miniatura da página no iPhone.
5. No repositório: **Settings → Pages → Deploy from a branch → `main` /
   `(root)` → Save**. Em ~1 minuto a loja fica no ar em
   `https://dooserv.github.io/loja-da-prix/`.

Sem HTTPS não funciona a instalação: o iPhone só instala PWA de site seguro,
e o Service Worker também exige HTTPS (a única exceção é `localhost`, para teste).

## Como instalar no iPhone (depois de publicado)

1. Abrir o endereço da loja no **Safari** (tem que ser o Safari — Chrome e
   outros navegadores no iPhone não instalam PWA na Tela de Início).
2. Tocar no botão **Compartilhar** (o quadradinho com a seta para cima).
3. Rolar e tocar em **“Adicionar à Tela de Início”**.
4. Confirmar o nome **Loja da Prix** e tocar em **Adicionar**.
5. Pronto: o ícone do disco aparece na tela inicial e a loja abre em tela
   cheia, como um app.

No Android (Chrome): abrir o endereço → menu ⋮ → **“Instalar app”** ou
**“Adicionar à tela inicial”**.

## Como a loja funciona

- **Catálogo**: discos com capa, artista, ano, gênero e valor. Busca, filtro
  por gênero e ordenação por preço/ano.
- **Página do disco**: virar a capa entre **Frente** e **Verso**, ler a
  descrição do álbum e ouvir a **prévia de 30 segundos** de cada faixa
  (uma a uma ou todas em sequência, com o disco girando no player).
- **Adicionar álbum**: buscar por artista + álbum, definir o valor do vinil, e
  a loja baixa sozinha capa da frente, capa do verso, descrição, faixas e
  prévias. Também dá para cadastrar manualmente e ajustar o preço de cada disco.
- **Carrinho**: quantidades, total e fechamento de pedido com código de
  confirmação, salvo no aparelho de quem visita.

Fontes públicas usadas (as mesmas da versão original da loja):

- **Apple Music / iTunes Search API** — busca, capa frontal, faixas e prévias de 30s;
  os valores iniciais são referência da Apple Music Brasil e podem ser ajustados.
- **MusicBrainz + Cover Art Archive** — capa do verso.
- **Wikipédia** — descrição do álbum.

## Limitações honestas

- Não há servidor nem conta: álbum adicionado e carrinho valem **na sessão
  de quem abre**, com **exportar/importar catálogo** para guardar e levar o
  catálogo de um aparelho para outro. Pedidos não chegam automaticamente para
  ninguém — o código de confirmação serve para combinar por WhatsApp.
- Capas de verso e descrições dependem das fontes públicas: alguns álbuns não
  têm foto do verso ou texto na Wikipédia, e aí a loja avisa em vez de mostrar
  material de outro disco. Dá para tentar de novo ou editar manualmente.
- Prévias, capas e descrições precisam de **internet**; offline, abre a loja
  (app shell em cache) e o catálogo já salvo, mas sem tocar prévias novas.
- Para a loja virar "de verdade" com catálogo igual para todo mundo e pedidos
  chegando para a dona, seria preciso um servidor/conta — isso fica para uma
  próxima etapa, se o Thiago quiser.
