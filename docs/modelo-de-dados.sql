-- Loja de Canecas de Natal - modelo de dados
-- Banco relacional (compativel com PostgreSQL / MySQL com ajustes de tipo)

CREATE TABLE usuarios (
    id              SERIAL PRIMARY KEY,
    nome            VARCHAR(120) NOT NULL,
    email           VARCHAR(160) NOT NULL UNIQUE,
    telefone        VARCHAR(30),
    endereco        VARCHAR(255),
    cidade          VARCHAR(80),
    uf              CHAR(2),
    criado_em       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE preferencias_design (
    usuario_id      INTEGER PRIMARY KEY REFERENCES usuarios(id) ON DELETE CASCADE,
    estilo          VARCHAR(40),   -- classico, fofo, divertido, elegante, pet
    cores           VARCHAR(120),  -- lista de cores favoritas separadas por virgula
    tamanho_ml      INTEGER,       -- 300 ou 450
    material        VARCHAR(40),   -- ceramica, porcelana, vidro
    bebida_favorita VARCHAR(60),   -- cafe, chocolate quente, cha...
    atualizado_em   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE produtos (
    id              SERIAL PRIMARY KEY,
    nome            VARCHAR(120) NOT NULL,
    descricao       TEXT,
    preco           NUMERIC(10,2) NOT NULL CHECK (preco >= 0),
    estilo          VARCHAR(40) NOT NULL,
    cor             VARCHAR(40) NOT NULL,
    tamanho_ml      INTEGER NOT NULL DEFAULT 300,
    material        VARCHAR(40) NOT NULL DEFAULT 'ceramica',
    imagem_url      TEXT,
    ativo           BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE favoritos (
    usuario_id      INTEGER NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    produto_id      INTEGER NOT NULL REFERENCES produtos(id) ON DELETE CASCADE,
    criado_em       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (usuario_id, produto_id)
);

CREATE TABLE pedidos (
    id              SERIAL PRIMARY KEY,
    usuario_id      INTEGER REFERENCES usuarios(id),
    nome_recebedor  VARCHAR(120) NOT NULL,
    endereco        VARCHAR(255) NOT NULL,
    forma_pagamento VARCHAR(30) NOT NULL,  -- pix, cartao, boleto
    mensagem_presente TEXT,
    cupom           VARCHAR(30),
    subtotal        NUMERIC(10,2) NOT NULL,
    desconto        NUMERIC(10,2) NOT NULL DEFAULT 0,
    frete           NUMERIC(10,2) NOT NULL DEFAULT 0,
    total           NUMERIC(10,2) NOT NULL,
    status          VARCHAR(30) NOT NULL DEFAULT 'registrado',
    criado_em       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE itens_pedido (
    id              SERIAL PRIMARY KEY,
    pedido_id       INTEGER NOT NULL REFERENCES pedidos(id) ON DELETE CASCADE,
    produto_id      INTEGER REFERENCES produtos(id),
    nome_produto    VARCHAR(120) NOT NULL,
    preco_unitario  NUMERIC(10,2) NOT NULL,
    quantidade      INTEGER NOT NULL CHECK (quantidade > 0),
    nome_personalizado VARCHAR(60),
    embrulho_presente BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE INDEX idx_produtos_estilo ON produtos(estilo);
CREATE INDEX idx_produtos_cor ON produtos(cor);
CREATE INDEX idx_pedidos_usuario ON pedidos(usuario_id);
