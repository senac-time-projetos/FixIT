-- Dados totalmente fictícios para demonstração local.
-- As senhas estão armazenadas somente como hashes bcrypt gerados pelo PHP.

USE projeto_integrador;

INSERT INTO usuarios (nome, email, senha_hash, perfil, situacao) VALUES
    ('Mariana Oliveira', 'mariana@fixit.test', '$2y$12$pnJl7Ol0Pk6uS51Etv50B.w3at9aUYxcLq2VfF1qMHko8zkHPRelG', 'colaborador', 'ativo'),
    ('Douglas Gomes', 'douglas@fixit.test', '$2y$12$uAmUUKnzD6watTtZiXViYOEF.78S6AuArGs.fqboClnj4g60tzk7m', 'tecnico', 'ativo'),
    ('Administrador FixIT', 'admin@fixit.test', '$2y$12$QFTNy.QSIALTZi8xjUa3BOPws3bkCxHhVF7TRZem2yFk7.hsP.QE.', 'administrador', 'ativo')
ON DUPLICATE KEY UPDATE nome = VALUES(nome), perfil = VALUES(perfil), situacao = VALUES(situacao);

INSERT INTO categorias (nome, descricao, situacao) VALUES
    ('Impressora', 'Impressoras, scanners e filas de impressão.', 'ativo'),
    ('Acesso', 'Contas, permissões e acesso a sistemas.', 'ativo'),
    ('Software', 'Instalação e suporte a programas.', 'ativo'),
    ('Rede', 'Conectividade cabeada, Wi-Fi e VPN.', 'ativo')
ON DUPLICATE KEY UPDATE descricao = VALUES(descricao), situacao = VALUES(situacao);
