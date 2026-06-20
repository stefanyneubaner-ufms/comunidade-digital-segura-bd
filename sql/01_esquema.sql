-- =====================================================================
-- Projeto: Comunidade Digital Segura
-- Arquivo: 01_esquema.sql
-- Descrição: Definição do esquema do banco de dados relacional
--            (DDL) utilizado pela aplicação web "Comunidade Digital
--            Segura". Implementa as entidades Administrador, Alerta,
--            Guia, Passo, Quiz, Pergunta, Opcao e Resposta, com chaves
--            primárias, chaves estrangeiras e restrições de integridade
--            (NOT NULL, CHECK, UNIQUE, ON DELETE).
-- SGBD de referência: SQLite 3 (compatível com PostgreSQL/MySQL com
--            pequenos ajustes de tipos, indicados em comentário).
-- =====================================================================

PRAGMA foreign_keys = ON;

-- ---------------------------------------------------------------------
-- Tabela: administrador
-- Representa o usuário responsável pelo cadastro e manutenção dos
-- alertas, guias e quizzes (RF: "cadastro de alertas pelo
-- administrador", definido no Módulo 1).
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS administrador;
CREATE TABLE administrador (
    id_administrador    INTEGER PRIMARY KEY AUTOINCREMENT,
    nome                 TEXT NOT NULL,
    email                TEXT NOT NULL UNIQUE,
    senha_hash           TEXT NOT NULL,
    criado_em            TEXT NOT NULL DEFAULT (datetime('now'))
);

-- ---------------------------------------------------------------------
-- Tabela: alerta
-- Representa os avisos de golpes digitais exibidos na página
-- "Alertas". O campo nivel segue o domínio já usado no front-end
-- (seguro | alerta | perigo).
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS alerta;
CREATE TABLE alerta (
    id_alerta            INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo               TEXT NOT NULL,
    texto                TEXT NOT NULL,
    nivel                TEXT NOT NULL CHECK (nivel IN ('seguro', 'alerta', 'perigo')),
    data_publicacao      TEXT NOT NULL DEFAULT (date('now')),
    id_administrador     INTEGER NOT NULL,
    CONSTRAINT fk_alerta_administrador
        FOREIGN KEY (id_administrador)
        REFERENCES administrador (id_administrador)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- ---------------------------------------------------------------------
-- Tabela: guia
-- Representa os guias práticos exibidos na página "Guias". Cada guia
-- possui um conjunto ordenado de passos (tabela "passo").
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS guia;
CREATE TABLE guia (
    id_guia              INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo               TEXT NOT NULL,
    resumo               TEXT NOT NULL,
    icone                TEXT,
    id_administrador     INTEGER NOT NULL,
    CONSTRAINT fk_guia_administrador
        FOREIGN KEY (id_administrador)
        REFERENCES administrador (id_administrador)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- ---------------------------------------------------------------------
-- Tabela: passo
-- Relacionamento 1:N com guia. Cada passo pertence a exatamente um
-- guia e possui uma ordem de exibição.
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS passo;
CREATE TABLE passo (
    id_passo             INTEGER PRIMARY KEY AUTOINCREMENT,
    id_guia              INTEGER NOT NULL,
    ordem                INTEGER NOT NULL CHECK (ordem > 0),
    descricao            TEXT NOT NULL,
    CONSTRAINT fk_passo_guia
        FOREIGN KEY (id_guia)
        REFERENCES guia (id_guia)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT uq_passo_guia_ordem UNIQUE (id_guia, ordem)
);

-- ---------------------------------------------------------------------
-- Tabela: quiz
-- Representa um quiz educativo, composto por várias perguntas.
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS quiz;
CREATE TABLE quiz (
    id_quiz              INTEGER PRIMARY KEY AUTOINCREMENT,
    titulo               TEXT NOT NULL,
    id_administrador     INTEGER NOT NULL,
    CONSTRAINT fk_quiz_administrador
        FOREIGN KEY (id_administrador)
        REFERENCES administrador (id_administrador)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- ---------------------------------------------------------------------
-- Tabela: pergunta
-- Relacionamento 1:N com quiz. Cada pergunta pertence a um único quiz.
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS pergunta;
CREATE TABLE pergunta (
    id_pergunta          INTEGER PRIMARY KEY AUTOINCREMENT,
    id_quiz              INTEGER NOT NULL,
    enunciado            TEXT NOT NULL,
    explicacao           TEXT NOT NULL,
    ordem                INTEGER NOT NULL CHECK (ordem > 0),
    CONSTRAINT fk_pergunta_quiz
        FOREIGN KEY (id_quiz)
        REFERENCES quiz (id_quiz)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT uq_pergunta_quiz_ordem UNIQUE (id_quiz, ordem)
);

-- ---------------------------------------------------------------------
-- Tabela: opcao
-- Relacionamento 1:N com pergunta. Cada opção pertence a uma única
-- pergunta. O campo correta indica qual alternativa é a resposta certa.
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS opcao;
CREATE TABLE opcao (
    id_opcao             INTEGER PRIMARY KEY AUTOINCREMENT,
    id_pergunta          INTEGER NOT NULL,
    texto                TEXT NOT NULL,
    correta              INTEGER NOT NULL DEFAULT 0 CHECK (correta IN (0, 1)),
    ordem                INTEGER NOT NULL CHECK (ordem > 0),
    CONSTRAINT fk_opcao_pergunta
        FOREIGN KEY (id_pergunta)
        REFERENCES pergunta (id_pergunta)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT uq_opcao_pergunta_ordem UNIQUE (id_pergunta, ordem)
);

-- ---------------------------------------------------------------------
-- Tabela: usuario
-- Representa o visitante da aplicação que responde aos quizzes.
-- Cadastro simplificado (sem login), usado apenas para registrar o
-- progresso e permitir relatórios de desempenho agregados.
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS usuario;
CREATE TABLE usuario (
    id_usuario           INTEGER PRIMARY KEY AUTOINCREMENT,
    nome                 TEXT NOT NULL,
    perfil               TEXT NOT NULL CHECK (perfil IN ('idoso', 'comerciante', 'outro')),
    criado_em            TEXT NOT NULL DEFAULT (datetime('now'))
);

-- ---------------------------------------------------------------------
-- Tabela: resposta
-- Registra a resposta de um usuário a uma pergunta de um quiz,
-- permitindo calcular o desempenho (RF: "exibição de quizzes com
-- feedback imediato"). Relacionamento N:N entre usuario e opcao,
-- resolvido por meio desta tabela associativa.
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS resposta;
CREATE TABLE resposta (
    id_resposta          INTEGER PRIMARY KEY AUTOINCREMENT,
    id_usuario           INTEGER NOT NULL,
    id_pergunta          INTEGER NOT NULL,
    id_opcao             INTEGER NOT NULL,
    respondido_em        TEXT NOT NULL DEFAULT (datetime('now')),
    CONSTRAINT fk_resposta_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuario (id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_resposta_pergunta
        FOREIGN KEY (id_pergunta)
        REFERENCES pergunta (id_pergunta)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_resposta_opcao
        FOREIGN KEY (id_opcao)
        REFERENCES opcao (id_opcao)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT uq_resposta_usuario_pergunta UNIQUE (id_usuario, id_pergunta)
);

-- ---------------------------------------------------------------------
-- Índices auxiliares para consultas frequentes da aplicação
-- ---------------------------------------------------------------------
CREATE INDEX idx_alerta_nivel ON alerta (nivel);
CREATE INDEX idx_alerta_data ON alerta (data_publicacao);
CREATE INDEX idx_passo_guia ON passo (id_guia);
CREATE INDEX idx_pergunta_quiz ON pergunta (id_quiz);
CREATE INDEX idx_opcao_pergunta ON opcao (id_pergunta);
CREATE INDEX idx_resposta_usuario ON resposta (id_usuario);
