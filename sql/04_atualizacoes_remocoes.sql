-- =====================================================================
-- Projeto: Comunidade Digital Segura
-- Arquivo: 04_atualizacoes_remocoes.sql
-- Descrição: Operações de UPDATE e DELETE demonstrando a manipulação
--            de dados sobre o esquema já populado, simulando ações de
--            manutenção realizadas pelo administrador da aplicação.
-- =====================================================================

PRAGMA foreign_keys = ON;

-- 1) UPDATE: o administrador reclassifica um alerta de "alerta" para
--    "perigo" após confirmar novos casos do golpe entre os usuários.
UPDATE alerta
SET nivel = 'perigo'
WHERE id_alerta = 3; -- "Mensagens de parente em apuros no WhatsApp"

-- 2) UPDATE: correção de texto em um guia, mantendo o histórico de
--   id_guia e sem afetar os passos já cadastrados.
UPDATE guia
SET resumo = 'Aprenda a montar uma senha segura e fácil de lembrar, sem precisar decorar letras e números aleatórios.'
WHERE id_guia = 1;

-- 3) UPDATE: inserir um novo passo extra em um guia existente
--    (primeiro insere, depois reordena os passos seguintes se
--    necessário). Aqui adicionamos um passo ao final do guia 2.
INSERT INTO passo (id_guia, ordem, descricao)
VALUES (2, 5, 'Desligue o Wi-Fi convidado (rede de visitantes) quando não estiver em uso.');

-- 4) DELETE: remover um alerta cujo tema já não é mais relevante
--    (ex.: alerta antigo sobre um golpe que deixou de circular).
--    A remoção é segura porque não existem outras tabelas dependentes
--    de "alerta" (FK aponta apenas de alerta para administrador).
DELETE FROM alerta
WHERE id_alerta = 4; -- "Recurso novo: confirmação em duas etapas" (substituído por novo guia)

-- 5) DELETE: remover a resposta de um usuário para permitir que ele
--    refaça uma pergunta específica do quiz (caso de "tentar novamente").
DELETE FROM resposta
WHERE id_usuario = 3 AND id_pergunta = 1;

-- 6) DELETE em cascata: ao remover um guia, todos os seus passos são
--    removidos automaticamente por força da cláusula
--    "ON DELETE CASCADE" definida na chave estrangeira de passo.guia.
--    Exemplo (comentado para não apagar dados de demonstração):
-- DELETE FROM guia WHERE id_guia = 3;

-- Conferência final do estado das tabelas após as operações acima.
SELECT 'alertas restantes' AS verificacao, COUNT(*) AS total FROM alerta
UNION ALL
SELECT 'passos do guia 2', COUNT(*) FROM passo WHERE id_guia = 2
UNION ALL
SELECT 'respostas do usuario 3', COUNT(*) FROM resposta WHERE id_usuario = 3;
