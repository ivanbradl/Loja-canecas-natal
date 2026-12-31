# Loja de Canecas de Natal

Loja virtual de canecas natalinas com catalogo com fotos, compra interativa, cadastro de usuarios e preferencias de design salvas em banco de dados.

Projeto de estudo de Ivan Fernandes, estudante de Analise e Desenvolvimento de Sistemas na Uninter e formando em Medicina Veterinaria pelo Unipe.

## Funcionalidades

- Vitrine com foto em destaque e contagem regressiva para o Natal.
- Catalogo de 10 canecas com fotos, busca, filtros por estilo e cor, favoritos e ordenacao por preco.
- Pagina de detalhe da peca com personalizacao de nome e embrulho de presente.
- Carrinho com cupom de desconto `NATAL10`, barra de frete gratis e calculo de frete.
- Checkout com Pix, cartao ou boleto, registrando o pedido sem cobranca real.
- Cadastro de usuario salvo em banco de dados: nome, contato, endereco e preferencias de design (estilo, cores, tamanho, material e bebida favorita).
- Vitrine personalizada destacando as canecas do estilo preferido do usuario.
- Historico de pedidos do usuario.
- Seguranca: cada usuario acessa apenas os proprios dados; visitantes sem sessao identificada navegam pelo catalogo, mas nao salvam cadastro nem pedido.

## Arquitetura

Aplicacao web full-stack: interface responsiva no navegador, servidor de aplicacao e banco de dados relacional para usuarios, preferencias, favoritos e pedidos.

Neste repositorio ficam a documentacao do projeto, o modelo de dados e os dados do catalogo:

- `docs/modelo-de-dados.sql` — schema das tabelas de usuarios, preferencias, produtos, favoritos, pedidos e itens do pedido.
- `docs/arquitetura.md` — decisoes de arquitetura, fluxo de compra e regras de seguranca.
- `data/produtos.json` — catalogo de canecas com precos, estilos e cores.

## Modelo de dados (resumo)

- `usuarios` — cadastro e contato.
- `preferencias_design` — estilo, cores, tamanho, material e bebida favorita de cada usuario.
- `produtos` — canecas do catalogo.
- `favoritos` — relacao usuario x produto.
- `pedidos` e `itens_pedido` — compras registradas, com personalizacao e embrulho.

## Proximos passos

- Reimplementar o back-end em Java com Spring Boot e banco SQL, como evolucao dos estudos.
- Autenticacao com senha criptografada e recuperacao de conta.
- Pagamento real via Pix e calculo de frete por CEP.
- Painel administrativo para cadastrar novas canecas e acompanhar pedidos.
- Testes automatizados das regras de carrinho, cupom e frete gratis.
