-- =====================================================================
-- Projeto: Comunidade Digital Segura
-- Arquivo: 03_consultas.sql
-- Descrição: Consultas (SELECT) demonstrativas sobre o banco de dados,
--            exercitando junções, agregações e filtros relevantes
--            para a aplicação.
-- =====================================================================

-- 1) Listar todos os alertas em ordem cronológica decrescente,
--    exibindo o nome do administrador responsável pela publicação.
SELECT a.id_alerta,
       a.titulo,
       a.nivel,
       a.data_publicacao,
       adm.nome AS publicado_por
FROM alerta a
JOIN administrador adm ON adm.id_administrador = a.id_administrador
ORDER BY a.data_publicacao DESC;

-- 2) Listar todos os guias com a quantidade de passos de cada um.
SELECT g.id_guia,
       g.titulo,
       COUNT(p.id_passo) AS total_passos
FROM guia g
LEFT JOIN passo p ON p.id_guia = g.id_guia
GROUP BY g.id_guia, g.titulo
ORDER BY g.titulo;

-- 3) Exibir o passo a passo completo de um guia específico, em ordem.
SELECT g.titulo AS guia, p.ordem, p.descricao
FROM passo p
JOIN guia g ON g.id_guia = p.id_guia
WHERE g.id_guia = 1
ORDER BY p.ordem;

-- 4) Exibir o quiz completo: pergunta, opções e qual é a correta.
SELECT q.titulo AS quiz,
       pe.ordem AS num_pergunta,
       pe.enunciado,
       op.ordem AS num_opcao,
       op.texto AS opcao,
       CASE op.correta WHEN 1 THEN 'CORRETA' ELSE '' END AS marcador
FROM pergunta pe
JOIN quiz q ON q.id_quiz = pe.id_quiz
JOIN opcao op ON op.id_pergunta = pe.id_pergunta
ORDER BY pe.ordem, op.ordem;

-- 5) Calcular o desempenho (% de acertos) de cada usuário no quiz.
SELECT u.nome,
       u.perfil,
       COUNT(r.id_resposta) AS perguntas_respondidas,
       SUM(op.correta) AS acertos,
       ROUND(100.0 * SUM(op.correta) / COUNT(r.id_resposta), 1) AS percentual_acerto
FROM usuario u
JOIN resposta r ON r.id_usuario = u.id_usuario
JOIN opcao op ON op.id_opcao = r.id_opcao
GROUP BY u.id_usuario, u.nome, u.perfil
ORDER BY percentual_acerto DESC;

-- 6) Identificar a pergunta com maior número de respostas incorretas
--    (indicador de tópico que precisa de mais reforço educativo).
SELECT pe.enunciado,
       COUNT(*) AS total_respostas,
       SUM(CASE WHEN op.correta = 0 THEN 1 ELSE 0 END) AS respostas_erradas
FROM resposta r
JOIN opcao op ON op.id_opcao = r.id_opcao
JOIN pergunta pe ON pe.id_pergunta = r.id_pergunta
GROUP BY pe.id_pergunta, pe.enunciado
ORDER BY respostas_erradas DESC;

-- 7) Contar quantos alertas existem por nível de gravidade.
SELECT nivel, COUNT(*) AS quantidade
FROM alerta
GROUP BY nivel
ORDER BY quantidade DESC;

-- 8) Buscar alertas que mencionem a palavra "PIX" no título ou texto
--    (simulação de busca textual simples no painel administrativo).
SELECT titulo, nivel, data_publicacao
FROM alerta
WHERE titulo LIKE '%PIX%' OR texto LIKE '%PIX%';
