# Arquitetura — Loja de Canecas de Natal

## Visao geral

Aplicacao web full-stack de comercio eletronico sazonal:

1. **Interface** — vitrine, catalogo com fotos, busca e filtros, detalhe da peca com personalizacao, carrinho, checkout e area "Minha conta", responsiva para celular e computador.
2. **Servidor** — regras de negocio de carrinho, cupom, frete, cadastro, preferencias, favoritos e pedidos.
3. **Banco de dados** — usuarios, preferencias de design, produtos, favoritos, pedidos e itens (ver `modelo-de-dados.sql`).

## Fluxo de compra

1. Usuario navega pelo catalogo, filtra por estilo/cor e favorita canecas.
2. No detalhe da peca, personaliza com nome e embrulho de presente; o preco e recalculado na hora.
3. No carrinho, aplica o cupom `NATAL10` (10% de desconto) e acompanha a barra de frete gratis.
4. No checkout, informa recebedor, endereco e forma de pagamento (Pix, cartao ou boleto).
5. O pedido e registrado no banco e aparece no historico da conta. Nenhuma cobranca real e processada nesta versao de estudo.

## Cadastro e preferencias

O cadastro guarda nome, contato, endereco e preferencias de design de xicaras: estilo, cores favoritas, tamanho, material e bebida favorita. Com essas preferencias, a vitrine destaca as canecas do estilo do usuario.

## Seguranca e privacidade

- Leitura e escrita de dados pessoais sao escopadas pela identidade verificada da sessao.
- Cada usuario ve apenas o proprio cadastro, favoritos e pedidos.
- Visitantes sem sessao identificada podem navegar pelo catalogo, mas nao salvam cadastro nem pedido.
- Senhas reais nunca devem ser usadas em versoes de estudo; a evolucao planejada usa autenticacao com senha criptografada.

## Regras de negocio testadas

- Personalizacao com nome e embrulho aumenta o preco da peca.
- Cupom `NATAL10` aplica 10% de desconto sobre o subtotal.
- Frete e cobrado abaixo do limite de frete gratis e zerado acima dele.
- Cadastro valida os campos obrigatorios e mantem os dados digitados em caso de erro de sessao.
