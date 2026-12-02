# ISSUE-55 — Publicar FixIT no Render Free

Status: Em implementação

Issue: `#55`

Trello: `[P1] Publicar FixIT no Render Free`

## Resultado

O repositório fornecerá uma imagem PHP/Apache reproduzível e um Blueprint Render
capaz de publicar o FixIT com o PostgreSQL Neon existente.

## Regras de implantação

- A imagem usa PHP 8.3, Apache, `pdo_pgsql`, `pdo_mysql`, `mbstring` e OPcache.
- Apache escuta `PORT`, com fallback `10000`, em todas as interfaces.
- `DATABASE_URL` é obrigatória no Render e nunca recebe valor versionado.
- `/health.php` verifica somente vida do processo, sem sessão, escrita ou
  dependência do banco.
- Sessões reconhecem HTTPS encaminhado pelo proxy do Render.
- O filesystem é tratado como efêmero; todos os dados persistentes ficam no
  Neon.

## Critérios de aceite

- [ ] Dockerfile constrói sem erro.
- [ ] Container responde na porta configurada e redireciona para o login.
- [ ] Health check retorna HTTP 200 e JSON.
- [ ] Login e acesso ao Neon funcionam dentro do container.
- [ ] `render.yaml` usa plano gratuito e exige `DATABASE_URL` manual.
- [ ] Guia de deploy documenta criação, variáveis, cold start e validação.
- [ ] URL pública é registrada após publicação.
