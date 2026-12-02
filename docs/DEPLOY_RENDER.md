# Deploy gratuito no Render

O FixIT usa um Web Service Docker gratuito no Render e mantém os dados no
PostgreSQL Neon. O filesystem do container é efêmero e não armazena dados de
negócio.

## Criar o serviço

1. No Render, escolha **New → Blueprint**.
2. Conecte o repositório `senac-time-projetos/FixIT`.
3. O Render lerá `render.yaml` e criará `fixit-senac` no plano Free.
4. Em `DATABASE_URL`, informe a URL PostgreSQL do Neon como Secret.
5. Confirme a criação e aguarde o build da imagem.

O Blueprint não contém a credencial. `DATABASE_URL` aparece com `sync: false`
para exigir a entrada manual no painel.

## Validar

- Abra `/health.php`: deve responder `{"status":"ok","service":"fixit"}`.
- Abra a URL raiz: deve redirecionar para a tela de login.
- Entre como administrador e confira Resumo, Usuários e Categorias.
- Entre como colaborador, abra um chamado e confirme a fila do técnico.

## Plano gratuito

O serviço pode dormir após 15 minutos sem tráfego. O primeiro acesso após esse
período pode levar cerca de um minuto. Abra a aplicação antes da apresentação.
Reinícios e deploys apagam arquivos gerados no container, mas não afetam o Neon.

## Atualizações

Commits integrados à `main` geram novo deploy automático. Se apenas a credencial
mudar, atualize `DATABASE_URL` no painel e solicite um deploy manual, sem alterar
arquivos do repositório.
