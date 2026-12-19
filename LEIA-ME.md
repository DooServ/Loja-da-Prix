# Loja da Prix — página da loja

Loja virtual de discos de vinil em preto com detalhes em amarelo mostarda:
catálogo **em grade** (2 discos por linha no celular, 3 no tablet, 4 no
computador), valores, prévia de 30 segundos de todas as faixas de cada disco,
carrinho/pedidos e função de adicionar álbum baixando automaticamente capa da
frente, capa do verso e descrição.

É só a página: clicar no link e abrir em qualquer navegador, no celular ou
no computador.

**Loja:** https://dooserv.github.io/Loja-da-Prix/  
**Painel da administradora:** https://dooserv.github.io/Loja-da-Prix/admin/

## O que tem nesta pasta

| Arquivo | Para que serve |
|---|---|
| `index.html` | Vitrine pública da loja (catálogo, prévias, carrinho e checkout) |
| `admin/index.html` | Painel da administradora com login por e-mail e senha |
| `icons/icon.svg` | Ícone do disco de vinil preto com rótulo amarelo mostarda (favicon da página) |
| `.nojekyll` | Arquivo vazio que faz o GitHub Pages servir a pasta do jeito que está |
| `supabase.sql` | Instalação do banco de dados (catálogo, estoque e pedidos para todos) |

## Como a loja funciona

- **Catálogo**: discos com capa, artista, ano, gênero e valor. Busca, filtro
  por gênero e ordenação por preço/ano.
- **Página do disco**: virar a capa entre **Frente** e **Verso**, ler a
  descrição do álbum e ouvir a **prévia de 30 segundos** de cada faixa
  (uma a uma ou todas em sequência, com o disco girando no player).
- **Adicionar álbum (painel `/admin`)**: buscar por artista + álbum, definir o valor do vinil, e
  a loja baixa sozinha capa da frente, capa do verso, descrição, faixas e
  prévias. Também dá para cadastrar manualmente e ajustar o preço de cada disco.
- **Excluir disco (painel `/admin`)**: botão de lixeira no canto de cada disco da grade e botão
  **“Excluir disco do catálogo”** na página do disco (área da dona da loja),
  sempre com confirmação antes de apagar. O disco sai da vitrine e do pedido.
- **Comprar/carrinho**: botão **Comprar** no card e **Comprar agora** na página
  do disco abrem o carrinho. O fechamento pede nome completo, CPF, e-mail,
  telefone/WhatsApp e endereço completo para envio, com validação, resumo de
  itens, subtotal, frete e total, além de código de confirmação.
- **Estoque**: cada disco tem quantidade em estoque (editável no painel da
  administradora). Ao fechar um pedido, o estoque baixa sozinho e o disco
  aparece como **Esgotado** quando a última cópia vende.
- **Pedidos**: no painel `/admin`, a aba **Pedidos** lista os pedidos fechados
  com andamento **Novo → Pago → Enviado** (ou Cancelado).
- **Frete pelo CEP**: em **Pagamentos e envio**, a tabela de frete
  (SC / Sul, Sudeste e Centro-Oeste / Norte e Nordeste + adicional por disco
  extra) faz a loja calcular pelo CEP do comprador, com preenchimento
  automático de cidade/UF pelo ViaCEP. Sem tabela, vale o frete fixo de
  reserva ou “a combinar”.
- **Pagamento**: no painel da administradora (`/admin`, com login por
  e-mail e senha), a aba **Pagamentos e envio** permite cadastrar WhatsApp da loja,
  frete fixo ou “a combinar” e links de PagSeguro, PicPay e Mercado Pago,
  além de Pix copia e cola/chave Pix. Nenhum link vem preenchido. No
  fechamento, o comprador escolhe a opção disponível, abre o pagamento ou
  copia o Pix, e envia o resumo completo pelo WhatsApp ou copia o resumo.
  Se nada estiver configurado, a página avisa e oferece combinar o pagamento
  com a loja, sem botão morto.

Fontes públicas usadas:

- **Apple Music / iTunes Search API** — busca, capa frontal, faixas e prévias
  de 30s; os valores iniciais são referência da Apple Music Brasil e podem ser
  ajustados.
- **MusicBrainz + Cover Art Archive** — capa do verso.
- **Wikipédia** — descrição do álbum.

## Banco de dados (para valer para todos os visitantes)

O banco gratuito do **Supabase** já está **conectado** nesta loja
(URL do projeto e chave publicável gravadas na configuração pública; a
chave secreta nunca vai para a página). Catálogo, estoque e configurações
já estão publicados no banco e valem para todos os visitantes. A vitrine
pública não tem menu de administração: a dona entra em `/admin` com
e-mail e senha, e o login é conferido no servidor pelo Supabase Auth.

Para conectar (uma vez só, pela dona da conta):

1. Criar conta/projeto gratuito em supabase.com.
2. **SQL Editor → New query**, colar o conteúdo de `supabase.sql` e **Run**.
3. **Authentication → Users → Add user**: e-mail da administradora e a
   senha escolhida para o painel.
4. **Project Settings → API**: copiar **Project URL** e a chave
   **anon/public** (nunca a `service_role`) e enviar, junto com o e-mail,
   para quem publica a página gravar na configuração. A administradora
   não vê nem edita esses dados na loja.
5. Depois de publicado, a administradora entra em `/admin` com e-mail e
   senha. Mudanças valem para todos, pedidos chegam na aba Pedidos de
   qualquer aparelho e o login é conferido no servidor.

## Limitações honestas

- Sem o banco conectado, mudanças e pedidos valem **no navegador de quem
  usa**; exportar/importar catálogo continua como cópia de segurança.
- A configuração de pagamentos, WhatsApp e frete salva no painel é
  sincronizada com o banco. Pedidos também podem ser enviados pelo
  WhatsApp, como antes.
- Capas de verso e descrições dependem das fontes públicas: alguns álbuns não
  têm foto do verso ou texto na Wikipédia, e aí a loja avisa em vez de mostrar
  material de outro disco. Dá para tentar de novo ou editar manualmente.
- Prévias, capas e descrições precisam de **internet**.
