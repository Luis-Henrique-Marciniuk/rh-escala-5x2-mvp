CREATE TABLE empresa (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(160) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE matriz_trabalhista (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    empresa_id BIGINT NOT NULL,
    versao INT NOT NULL,
    vigencia_inicio DATE NOT NULL,
    vigencia_fim DATE NULL,
    interjornada_min_horas INT NOT NULL DEFAULT 11,
    aprovada BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE KEY uk_empresa_matriz_versao (empresa_id, versao),
    CONSTRAINT fk_matriz_empresa FOREIGN KEY (empresa_id) REFERENCES empresa(id)
);

CREATE TABLE colaborador (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    empresa_id BIGINT NOT NULL,
    nome VARCHAR(160) NOT NULL,
    cpf_hash VARCHAR(128) NOT NULL,
    matricula VARCHAR(40) NOT NULL,
    data_admissao DATE NOT NULL,
    data_desligamento DATE NULL,
    INDEX idx_colab_empresa (empresa_id),
    UNIQUE KEY uk_empresa_matricula (empresa_id, matricula),
    CONSTRAINT fk_colab_empresa FOREIGN KEY (empresa_id) REFERENCES empresa(id)
);

CREATE TABLE cobranca_pix (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    empresa_id BIGINT NOT NULL,
    competencia VARCHAR(7) NOT NULL,
    valor_centavos BIGINT NOT NULL,
    txid_externo VARCHAR(120) UNIQUE,
    status VARCHAR(24) NOT NULL DEFAULT 'PENDENTE',
    liquidado_em TIMESTAMP NULL,
    INDEX idx_pix_empresa (empresa_id),
    CONSTRAINT fk_pix_empresa FOREIGN KEY (empresa_id) REFERENCES empresa(id)
);

CREATE TABLE liquidacao_pix_evento (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    cobranca_id BIGINT NOT NULL,
    evento_id_provedor VARCHAR(120) NOT NULL,
    origem VARCHAR(16) NOT NULL,
    processado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_evento_provedor (evento_id_provedor),
    CONSTRAINT fk_liq_cobranca FOREIGN KEY (cobranca_id) REFERENCES cobranca_pix(id)
);

INSERT INTO empresa (nome, ativo) VALUES ('Empresa Teste Alpha', TRUE), ('Empresa Teste Beta', TRUE);
INSERT INTO matriz_trabalhista (empresa_id, versao, vigencia_inicio, interjornada_min_horas, aprovada)
VALUES (1, 1, '2026-01-01', 11, TRUE), (2, 1, '2026-01-01', 11, TRUE);
