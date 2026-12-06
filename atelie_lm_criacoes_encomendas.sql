-- =========================================================
-- ATELIÊ LM CRIAÇÕES
-- Banco de dados: MariaDB
-- Modelo: loja de papelaria personalizada + encomendas + orçamentos + IA
-- Estrutura: 14 tabelas
-- =========================================================

CREATE DATABASE atelie_lm_criacoes
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE atelie_lm_criacoes;

-- ---------------------------------------------------------
-- 1. USUÁRIO
-- Clientes e administradores ficam na mesma tabela.
-- tipo_usuario: 0 = cliente; 1 = administrador (TINYINT UNSIGNED).
-- Os campos BOOLEAN abaixo representam valores 0 (FALSE) ou 1 (TRUE).
-- No MariaDB, BOOLEAN é um sinônimo de TINYINT(1).
-- A senha deve ser salva pelo PHP usando password_hash().
-- ---------------------------------------------------------
CREATE TABLE usuario (
    id_usuario INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    login VARCHAR(45) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    tipo_usuario TINYINT UNSIGNED NOT NULL DEFAULT 0,

    cep VARCHAR(9),
    logradouro VARCHAR(100),
    numero VARCHAR(15),
    complemento VARCHAR(100),
    bairro VARCHAR(80),
    cidade VARCHAR(80),
    uf CHAR(2),

    data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 2. CATEGORIA
-- ---------------------------------------------------------
CREATE TABLE categoria (
    id_categoria INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(60) NOT NULL UNIQUE,
    descricao_categoria VARCHAR(150)
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 3. PRODUTO
-- controla_estoque = FALSE: produto feito sob encomenda.
-- controla_estoque = TRUE: produto com estoque controlado.
-- ---------------------------------------------------------
CREATE TABLE produto (
    id_produto INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    descricao TEXT,
    id_categoria INT UNSIGNED NOT NULL,
    imagem VARCHAR(255),
    controla_estoque BOOLEAN NOT NULL DEFAULT FALSE,
    estoque INT UNSIGNED NOT NULL DEFAULT 0,
    permite_personalizacao BOOLEAN NOT NULL DEFAULT FALSE,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_produto_preco CHECK (preco >= 0),
    CONSTRAINT fk_produto_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES categoria(id_categoria)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 4. CARRINHO
-- Um carrinho por usuário. Ele pode conter várias encomendas;
-- cada encomenda agrupa seus próprios itens.
-- ---------------------------------------------------------
CREATE TABLE carrinho (
    id_carrinho INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT UNSIGNED NOT NULL UNIQUE,
    data_criacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_carrinho_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuario(id_usuario)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 5. ENCOMENDA
-- Cada encomenda é um agrupamento independente dentro do carrinho.
-- Uma encomenda pode conter vários produtos e personalizações.
-- Encomendas diferentes podem ser finalizadas no mesmo pedido.
-- id_carrinho fica NULL depois da finalização; id_pedido passa
-- a identificar o pedido que reuniu as encomendas.
-- ---------------------------------------------------------
CREATE TABLE encomenda (
    id_encomenda INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_carrinho INT UNSIGNED NULL,
    id_pedido INT UNSIGNED NULL,
    titulo VARCHAR(100) NOT NULL,
    origem ENUM('orcamento', 'catalogo') NOT NULL DEFAULT 'catalogo',
    data_criacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY uq_encomenda_pedido (id_encomenda, id_pedido),
    CONSTRAINT fk_encomenda_carrinho
        FOREIGN KEY (id_carrinho)
        REFERENCES carrinho(id_carrinho)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 6. ITEM_CARRINHO
-- Cada item pertence a uma encomenda. id_produto pode ser NULL
-- para produtos personalizados que não existem no catálogo.
-- Nome e preço são registrados como retrato no momento da inclusão.
-- Não há UNIQUE por produto: o mesmo produto pode aparecer mais
-- de uma vez, inclusive com personalizações diferentes.
-- ---------------------------------------------------------
CREATE TABLE item_carrinho (
    id_item_carrinho INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_encomenda INT UNSIGNED NOT NULL,
    id_produto INT UNSIGNED NULL,
    nome_produto VARCHAR(100) NOT NULL,
    quantidade INT UNSIGNED NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT chk_item_carrinho_quantidade CHECK (quantidade > 0),
    CONSTRAINT chk_item_carrinho_preco CHECK (preco_unitario >= 0),
    CONSTRAINT fk_item_carrinho_encomenda
        FOREIGN KEY (id_encomenda)
        REFERENCES encomenda(id_encomenda)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_item_carrinho_produto
        FOREIGN KEY (id_produto)
        REFERENCES produto(id_produto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 7. PEDIDO
-- O endereço é uma cópia do endereço usado no momento
-- da compra, preservando o histórico mesmo se o usuário
-- alterar seu cadastro depois.
-- ---------------------------------------------------------
CREATE TABLE pedido (
    id_pedido INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT UNSIGNED NOT NULL,
    data_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valor_total DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    status_pedido ENUM(
        'aguardando_confirmacao',
        'confirmado',
        'em_producao',
        'pronto',
        'enviado',
        'entregue',
        'cancelado'
    ) NOT NULL DEFAULT 'aguardando_confirmacao',

    destinatario VARCHAR(100) NOT NULL,
    telefone_entrega VARCHAR(20),
    cep_entrega VARCHAR(9) NOT NULL,
    logradouro_entrega VARCHAR(100) NOT NULL,
    numero_entrega VARCHAR(15) NOT NULL,
    complemento_entrega VARCHAR(100),
    bairro_entrega VARCHAR(80) NOT NULL,
    cidade_entrega VARCHAR(80) NOT NULL,
    uf_entrega CHAR(2) NOT NULL,

    CONSTRAINT chk_pedido_valor CHECK (valor_total >= 0),
    CONSTRAINT fk_pedido_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuario(id_usuario)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- O vínculo com pedido é criado aqui porque a tabela pedido
-- precisa existir antes da chave estrangeira.
ALTER TABLE encomenda
    ADD CONSTRAINT fk_encomenda_pedido
        FOREIGN KEY (id_pedido)
        REFERENCES pedido(id_pedido)
        ON UPDATE CASCADE
        ON DELETE SET NULL;

-- ---------------------------------------------------------
-- 8. ITEM_PEDIDO
-- Cada item mantém o vínculo com sua encomenda original.
-- nome_produto e preco_unitario guardam um retrato do produto
-- no momento da compra. id_produto pode ser NULL para itens
-- personalizados que não existem no catálogo padrão.
-- ---------------------------------------------------------
CREATE TABLE item_pedido (
    id_item_pedido INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT UNSIGNED NOT NULL,
    id_encomenda INT UNSIGNED NOT NULL,
    id_produto INT UNSIGNED NULL,
    nome_produto VARCHAR(100) NOT NULL,
    quantidade INT UNSIGNED NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT chk_item_pedido_quantidade CHECK (quantidade > 0),
    CONSTRAINT chk_item_pedido_preco CHECK (preco_unitario >= 0),
    CONSTRAINT fk_item_pedido_encomenda_pedido
        FOREIGN KEY (id_encomenda, id_pedido)
        REFERENCES encomenda(id_encomenda, id_pedido)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_item_pedido_produto
        FOREIGN KEY (id_produto)
        REFERENCES produto(id_produto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;


-- ---------------------------------------------------------
-- 9. ORCAMENTO
-- Um orçamento aprovado pode ser convertido em uma encomenda.
-- A encomenda, por sua vez, pode entrar no carrinho e depois
-- fazer parte de um pedido com outras encomendas.
-- ---------------------------------------------------------
CREATE TABLE orcamento (
    id_orcamento INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT UNSIGNED NOT NULL,
    descricao_solicitacao TEXT NOT NULL,
    valor_estimado DECIMAL(10,2),
    status_orcamento ENUM(
        'solicitado',
        'em_analise',
        'aguardando_aprovacao',
        'aprovado',
        'recusado',
        'convertido',
        'cancelado'
    ) NOT NULL DEFAULT 'solicitado',
    data_orcamento DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_encomenda INT UNSIGNED UNIQUE,

    CONSTRAINT chk_orcamento_valor CHECK (
        valor_estimado IS NULL OR valor_estimado >= 0
    ),
    CONSTRAINT fk_orcamento_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuario(id_usuario)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_orcamento_encomenda
        FOREIGN KEY (id_encomenda)
        REFERENCES encomenda(id_encomenda)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 10. ITEM_ORCAMENTO
-- Registra os produtos, quantidades e valores apresentados
-- em cada orçamento, inclusive produtos fora do catálogo.
-- ---------------------------------------------------------
CREATE TABLE item_orcamento (
    id_item_orcamento INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_orcamento INT UNSIGNED NOT NULL,
    id_produto INT UNSIGNED NULL,
    nome_produto VARCHAR(100) NOT NULL,
    quantidade INT UNSIGNED NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT chk_item_orcamento_quantidade CHECK (quantidade > 0),
    CONSTRAINT chk_item_orcamento_preco CHECK (preco_unitario >= 0),
    CONSTRAINT fk_item_orcamento_orcamento
        FOREIGN KEY (id_orcamento)
        REFERENCES orcamento(id_orcamento)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_item_orcamento_produto
        FOREIGN KEY (id_produto)
        REFERENCES produto(id_produto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 11. PERSONALIZACAO
-- A personalização pode acompanhar o item durante o orçamento,
-- o carrinho e o pedido. Em cada registro, apenas um dos três
-- vínculos deve ser preenchido.
-- ---------------------------------------------------------
CREATE TABLE personalizacao (
    id_personalizacao INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_item_orcamento INT UNSIGNED NULL UNIQUE,
    id_item_carrinho INT UNSIGNED NULL UNIQUE,
    id_item_pedido INT UNSIGNED NULL UNIQUE,
    tema VARCHAR(80),
    cor VARCHAR(40),
    nome_personalizado VARCHAR(100),
    observacoes TEXT,

    CONSTRAINT chk_personalizacao_vinculo CHECK (
        (id_item_orcamento IS NOT NULL AND id_item_carrinho IS NULL AND id_item_pedido IS NULL)
        OR (id_item_orcamento IS NULL AND id_item_carrinho IS NOT NULL AND id_item_pedido IS NULL)
        OR (id_item_orcamento IS NULL AND id_item_carrinho IS NULL AND id_item_pedido IS NOT NULL)
    ),
    CONSTRAINT fk_personalizacao_item_orcamento
        FOREIGN KEY (id_item_orcamento)
        REFERENCES item_orcamento(id_item_orcamento)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_personalizacao_item_carrinho
        FOREIGN KEY (id_item_carrinho)
        REFERENCES item_carrinho(id_item_carrinho)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_personalizacao_item_pedido
        FOREIGN KEY (id_item_pedido)
        REFERENCES item_pedido(id_item_pedido)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 12. AVALIACAO
-- Uma avaliação por item comprado.
-- ---------------------------------------------------------
CREATE TABLE avaliacao (
    id_avaliacao INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_item_pedido INT UNSIGNED NOT NULL UNIQUE,
    nota TINYINT UNSIGNED NOT NULL,
    comentario TEXT,
    data_avaliacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_avaliacao_nota CHECK (nota BETWEEN 1 AND 5),
    CONSTRAINT fk_avaliacao_item_pedido
        FOREIGN KEY (id_item_pedido)
        REFERENCES item_pedido(id_item_pedido)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 13. CONVERSA_IA
-- ---------------------------------------------------------
CREATE TABLE conversa_ia (
    id_conversa INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT UNSIGNED NOT NULL,
    data_inicio DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assunto VARCHAR(150),

    CONSTRAINT fk_conversa_ia_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuario(id_usuario)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- 14. MENSAGEM_IA
-- ---------------------------------------------------------
CREATE TABLE mensagem_ia (
    id_mensagem INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_conversa INT UNSIGNED NOT NULL,
    conteudo TEXT NOT NULL,
    remetente ENUM('usuario', 'ia', 'admin') NOT NULL,
    data_mensagem DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_mensagem_ia_conversa
        FOREIGN KEY (id_conversa)
        REFERENCES conversa_ia(id_conversa)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- =========================================================
-- DADOS INICIAIS DE EXEMPLO
-- =========================================================

INSERT IGNORE INTO categoria (nome_categoria, descricao_categoria) VALUES
('Agendas', 'Agendas personalizadas'),
('Cadernos', 'Cadernos e blocos personalizados'),
('Convites', 'Convites para festas e eventos'),
('Lembrancinhas', 'Lembrancinhas personalizadas'),
('Papelaria para festas', 'Itens de papelaria para festas');

-- Exemplos de produtos. Ajuste os preços e informações
-- conforme o catálogo real do Ateliê LM Criações.
INSERT INTO produto
(nome, preco, descricao, id_categoria, controla_estoque, estoque, permite_personalizacao)
SELECT 'Caderno personalizado', 35.00,
       'Caderno com capa personalizada sob encomenda',
       id_categoria, FALSE, 0, TRUE
FROM categoria
WHERE nome_categoria = 'Cadernos'
AND NOT EXISTS (
    SELECT 1 FROM produto WHERE nome = 'Caderno personalizado'
);

INSERT INTO produto
(nome, preco, descricao, id_categoria, controla_estoque, estoque, permite_personalizacao)
SELECT 'Convite personalizado', 5.00,
       'Convite personalizado por unidade',
       id_categoria, TRUE, 50, TRUE
FROM categoria
WHERE nome_categoria = 'Convites'
AND NOT EXISTS (
    SELECT 1 FROM produto WHERE nome = 'Convite personalizado'
);

-- FIM DO SCRIPT
