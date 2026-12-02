<?php
declare(strict_types=1);

$root = dirname(__DIR__);

function renderDeploymentAssert(bool $condition, string $message): void
{
    if (!$condition) {
        fwrite(STDERR, "FALHA: {$message}\n");
        exit(1);
    }
}

$dockerfile = file_get_contents($root . '/Dockerfile');
$blueprint = file_get_contents($root . '/render.yaml');
$health = file_get_contents($root . '/health.php');
$entrypoint = file_get_contents($root . '/docker/render-entrypoint.sh');
$session = file_get_contents($root . '/backend/security/NativeSession.php');

foreach (['pdo_pgsql', 'pdo_mysql', 'mbstring', 'opcache'] as $extension) {
    renderDeploymentAssert(str_contains($dockerfile, $extension), 'Dockerfile precisa instalar ' . $extension);
}
renderDeploymentAssert(str_contains($entrypoint, '${PORT:-10000}'), 'entrypoint precisa respeitar PORT');
renderDeploymentAssert(str_contains($blueprint, 'plan: free'), 'Blueprint precisa usar plano gratuito');
renderDeploymentAssert(str_contains($blueprint, 'healthCheckPath: /health.php'), 'Blueprint precisa configurar health check');
renderDeploymentAssert(str_contains($blueprint, "key: DATABASE_URL\n        sync: false"), 'DATABASE_URL precisa ser manual e sem valor versionado');
renderDeploymentAssert(!str_contains($blueprint, 'postgresql://'), 'Blueprint não pode conter credencial');
renderDeploymentAssert(!str_contains($health, 'bootstrap.php') && !str_contains($health, 'DATABASE_URL'), 'health check não pode depender do banco');
renderDeploymentAssert(str_contains($session, 'HTTP_X_FORWARDED_PROTO'), 'sessão precisa reconhecer HTTPS do proxy');

echo "OK: configuração de deploy Render validada.\n";
