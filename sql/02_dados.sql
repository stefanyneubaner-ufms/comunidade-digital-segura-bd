-- =====================================================================
-- Projeto: Comunidade Digital Segura
-- Arquivo: 02_dados.sql
-- Descrição: Inserção de dados iniciais (DML - INSERT), reaproveitando
--            o conteúdo educativo já validado na primeira versão
--            navegável da aplicação (Módulo 2), agora persistido em
--            banco de dados relacional.
-- =====================================================================

PRAGMA foreign_keys = ON;

-- ---------------------------------------------------------------------
-- Administrador
-- ---------------------------------------------------------------------
INSERT INTO administrador (nome, email, senha_hash) VALUES
('Stefany Caroline Neubaner Teixeira', 'stefany.admin@comunidadedigitalsegura.org', 'hash_placeholder_nao_usar_em_producao');

-- ---------------------------------------------------------------------
-- Alertas
-- ---------------------------------------------------------------------
INSERT INTO alerta (titulo, texto, nivel, data_publicacao, id_administrador) VALUES
('Golpe do PIX falso de devolução',
 'Criminosos enviam mensagem dizendo que um PIX foi feito "por engano" e pedem a devolução por outro link. Não existe devolução automática de PIX por link. Nunca clique nesses links e confirme qualquer cobrança diretamente no aplicativo do seu banco.',
 'perigo', '2026-06-15', 1),
('Falso funcionário do banco por telefone',
 'Uma pessoa liga se identificando como "segurança do banco" e pede a senha ou o código que chegou por SMS. Nenhum banco pede sua senha por telefone. Desligue e ligue de volta usando o número oficial impresso no cartão.',
 'perigo', '2026-06-10', 1),
('Mensagens de "parente em apuros" no WhatsApp',
 'Um número desconhecido se apresenta como filho ou neto, diz que trocou de celular e pede dinheiro com urgência. Antes de enviar qualquer valor, ligue para a pessoa pelo número que você já tinha salvo.',
 'alerta', '2026-06-02', 1),
('Recurso novo: confirmação em duas etapas',
 'A maioria dos aplicativos de banco já oferece a confirmação em duas etapas. Ativar esse recurso é gratuito e dificulta muito a ação de criminosos, mesmo que eles descubram sua senha.',
 'seguro', '2026-05-28', 1);

-- ---------------------------------------------------------------------
-- Guia 1: Como criar uma senha forte e fácil de lembrar
-- ---------------------------------------------------------------------
INSERT INTO guia (titulo, resumo, icone, id_administrador) VALUES
('Como criar uma senha forte e fácil de lembrar',
 'Aprenda a montar uma senha segura sem precisar decorar letras e números aleatórios.',
 '🔒', 1);

INSERT INTO passo (id_guia, ordem, descricao) VALUES
(1, 1, 'Escolha uma frase curta que só você entenda, como um lugar e um ano especiais para você.'),
(1, 2, 'Junte as palavras sem espaço, por exemplo: PraiaItanhaem1998.'),
(1, 3, 'Troque uma letra por um número parecido, como trocar o "e" por "3".'),
(1, 4, 'Use essa senha só nos aplicativos mais importantes, como o banco e o e-mail.'),
(1, 5, 'Nunca compartilhe essa senha com ninguém, mesmo que a pessoa diga que é do banco.');

-- ---------------------------------------------------------------------
-- Guia 2: Como proteger o Wi-Fi da sua casa ou loja
-- ---------------------------------------------------------------------
INSERT INTO guia (titulo, resumo, icone, id_administrador) VALUES
('Como proteger o Wi-Fi da sua casa ou loja',
 'Um Wi-Fi sem proteção permite que estranhos usem sua internet e vejam o que você faz online.',
 '📶', 1);

INSERT INTO passo (id_guia, ordem, descricao) VALUES
(2, 1, 'Verifique se sua rede Wi-Fi tem um cadeado ao lado do nome, isso indica que ela é protegida.'),
(2, 2, 'Troque a senha que vem de fábrica no aparelho por uma senha própria.'),
(2, 3, 'Não compartilhe a senha do Wi-Fi do comércio com clientes em papéis visíveis ao público.'),
(2, 4, 'Se possível, peça ajuda a um técnico de confiança para configurar a rede uma vez por ano.');

-- ---------------------------------------------------------------------
-- Guia 3: Descarte seguro de celulares e computadores antigos
-- ---------------------------------------------------------------------
INSERT INTO guia (titulo, resumo, icone, id_administrador) VALUES
('Descarte seguro de celulares e computadores antigos',
 'Antes de doar, vender ou jogar fora um aparelho, é preciso apagar os dados pessoais.',
 '♻️', 1);

INSERT INTO passo (id_guia, ordem, descricao) VALUES
(3, 1, 'Faça backup das fotos e contatos importantes em outro aparelho ou na nuvem.'),
(3, 2, 'Retire o chip e o cartão de memória do aparelho antigo.'),
(3, 3, 'Use a opção "Restaurar configurações de fábrica" nas configurações do aparelho.'),
(3, 4, 'Leve o aparelho a um ponto de coleta de lixo eletrônico, nunca no lixo comum.');

-- ---------------------------------------------------------------------
-- Guia 4: Como reconhecer uma cobrança falsa por PIX ou boleto
-- ---------------------------------------------------------------------
INSERT INTO guia (titulo, resumo, icone, id_administrador) VALUES
('Como reconhecer uma cobrança falsa por PIX ou boleto',
 'Pequenos sinais ajudam a identificar uma cobrança que não é legítima antes de pagar.',
 '💳', 1);

INSERT INTO passo (id_guia, ordem, descricao) VALUES
(4, 1, 'Confira se o nome de quem recebe o PIX é realmente da empresa ou pessoa esperada.'),
(4, 2, 'Desconfie de boletos enviados por mensagem com urgência ou desconto muito alto.'),
(4, 3, 'Em caso de dúvida, entre em contato pelo telefone oficial da empresa antes de pagar.'),
(4, 4, 'Nunca pague algo só porque recebeu uma ligação dizendo que é "urgente".');

-- ---------------------------------------------------------------------
-- Quiz: Você reconhece um golpe digital?
-- ---------------------------------------------------------------------
INSERT INTO quiz (titulo, id_administrador) VALUES
('Quiz: Você reconhece um golpe digital?', 1);

-- Pergunta 1
INSERT INTO pergunta (id_quiz, enunciado, explicacao, ordem) VALUES
(1, 'Você recebe uma mensagem dizendo que fez um PIX errado e que precisa devolver o dinheiro clicando em um link. O que fazer?',
 'Não existe devolução de PIX por link enviado por mensagem. Sempre confira direto no aplicativo do seu banco.', 1);

INSERT INTO opcao (id_pergunta, texto, correta, ordem) VALUES
(1, 'Clicar no link e devolver o dinheiro rapidamente, antes que vire problema.', 0, 1),
(1, 'Não clicar em nada e verificar diretamente no aplicativo do banco se há algum PIX recebido.', 1, 2),
(1, 'Responder a mensagem pedindo mais detalhes sobre quem enviou o PIX.', 0, 3);

-- Pergunta 2
INSERT INTO pergunta (id_quiz, enunciado, explicacao, ordem) VALUES
(1, 'Uma pessoa liga se identificando como funcionário do banco e pede sua senha para "resolver um problema" na conta. O que fazer?',
 'Nenhum banco pede sua senha por telefone. Desligue e ligue de volta usando o número oficial do cartão.', 2);

INSERT INTO opcao (id_pergunta, texto, correta, ordem) VALUES
(2, 'Informar a senha, já que a pessoa disse que trabalha no banco.', 0, 1),
(2, 'Desligar a ligação e procurar o número oficial do banco para confirmar a situação.', 1, 2),
(2, 'Pedir para a pessoa ligar mais tarde, mas informar a senha por mensagem.', 0, 3);

-- Pergunta 3
INSERT INTO pergunta (id_quiz, enunciado, explicacao, ordem) VALUES
(1, 'Você recebe uma mensagem de um número desconhecido dizendo ser seu neto, que trocou de celular e precisa de dinheiro com urgência. O que fazer?',
 'Sempre confirme por uma ligação no número que você já conhecia antes de enviar qualquer valor.', 3);

INSERT INTO opcao (id_pergunta, texto, correta, ordem) VALUES
(3, 'Enviar o dinheiro imediatamente, pois é uma emergência familiar.', 0, 1),
(3, 'Ligar para o neto no número que você já tinha salvo antes de fazer qualquer pagamento.', 1, 2),
(3, 'Pedir para a pessoa enviar uma foto como prova e, se a foto parecer real, enviar o dinheiro.', 0, 3);

-- Pergunta 4
INSERT INTO pergunta (id_quiz, enunciado, explicacao, ordem) VALUES
(1, 'Qual destas é uma boa prática para proteger suas contas online?',
 'A confirmação em duas etapas dificulta muito a ação de criminosos, mesmo que eles descubram sua senha.', 4);

INSERT INTO opcao (id_pergunta, texto, correta, ordem) VALUES
(4, 'Usar a mesma senha simples em todos os aplicativos para não esquecer.', 0, 1),
(4, 'Ativar a confirmação em duas etapas nos aplicativos que oferecem esse recurso.', 1, 2),
(4, 'Anotar todas as senhas em um papel colado perto do computador.', 0, 3);

-- ---------------------------------------------------------------------
-- Usuários de exemplo (para demonstrar consultas de desempenho)
-- ---------------------------------------------------------------------
INSERT INTO usuario (nome, perfil) VALUES
('Maria das Graças Souza', 'idoso'),
('João Pedro Lima', 'comerciante'),
('Antônio Carlos Ferreira', 'idoso');

-- ---------------------------------------------------------------------
-- Respostas de exemplo
-- Maria: acerta 1 e 2, erra 3, acerta 4
-- João: acerta todas
-- Antônio: erra 1 e 3, acerta 2 e 4
-- ---------------------------------------------------------------------
INSERT INTO resposta (id_usuario, id_pergunta, id_opcao) VALUES
(1, 1, 2), (1, 2, 5), (1, 3, 7), (1, 4, 11),
(2, 1, 2), (2, 2, 5), (2, 3, 8), (2, 4, 11),
(3, 1, 1), (3, 2, 5), (3, 3, 7), (3, 4, 11);
