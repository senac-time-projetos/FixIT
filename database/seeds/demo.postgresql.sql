-- Contas e categorias fictícias para o ambiente acadêmico compartilhado.
-- Troque a senha do administrador após o primeiro acesso.

INSERT INTO usuarios (nome, email, senha_hash, perfil, situacao) VALUES
    ('Mariana Oliveira', 'mariana@fixit.test', '$2y$12$pnJl7Ol0Pk6uS51Etv50B.w3at9aUYxcLq2VfF1qMHko8zkHPRelG', 'colaborador', 'ativo'),
    ('Douglas Gomes', 'douglas@fixit.test', '$2y$12$uAmUUKnzD6watTtZiXViYOEF.78S6AuArGs.fqboClnj4g60tzk7m', 'tecnico', 'ativo'),
    ('Administrador FixIT', 'admin@fixit.test', '$2y$12$QFTNy.QSIALTZi8xjUa3BOPws3bkCxHhVF7TRZem2yFk7.hsP.QE.', 'administrador', 'ativo')
ON CONFLICT (email) DO UPDATE SET nome = EXCLUDED.nome, perfil = EXCLUDED.perfil, situacao = EXCLUDED.situacao;

INSERT INTO categorias (nome, descricao, situacao) VALUES
    ('Impressora', 'Impressoras, scanners e filas de impressão.', 'ativo'),
    ('Acesso', 'Contas, permissões e acesso a sistemas.', 'ativo'),
    ('Software', 'Instalação e suporte a programas.', 'ativo'),
    ('Rede', 'Conectividade cabeada, Wi-Fi e VPN.', 'ativo')
ON CONFLICT (nome) DO UPDATE SET descricao = EXCLUDED.descricao, situacao = EXCLUDED.situacao;
