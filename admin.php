<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Área administrativa | Ateliê LM Criações</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
</head>

<body class="perfil-page admin-page">
    <header class="perfil-sidebar">
        <nav>
            <a href="index.php" aria-label="Voltar à vitrine"><img class="logo"
                    src="https://imglink.cc/cdn/tSysD6IzB-.jpg" alt="Logo Ateliê LM Criações"></a>
            <p class="Texto-P">Feito com carinho, pensado para você!</p>
            <div class="menu">
                <a href="index.php"><i class="bi bi-house"></i> Vitrine</a>
                <a href="perfil.php"><i class="bi bi-person-circle"></i> Meu perfil</a>
                <a href="admin.php" class="ativo"><i class="bi bi-clipboard-data"></i> Administração</a>
                <a href="#" id="adminLogout"><i class="bi bi-box-arrow-left"></i> Sair</a>
            </div>
        </nav>
    </header>
    <main class="perfil-main">
        <div class="perfil-wrap">
            <div class="perfil-heading">
                <div><span class="perfil-eyebrow">GESTÃO DO ATELIÊ</span>
                    <h1>Área administrativa</h1>
                    <p>Visualize os pedidos e orçamentos registrados pelas contas deste navegador.</p>
                </div>
                <span class="perfil-role"><i class="bi bi-shield-check"></i> Administrador</span>
            </div>
            <section class="admin-summary">
                <article class="admin-stat"><span><i class="bi bi-people"></i> Clientes cadastrados</span><strong
                        id="totalClients">0</strong></article>
                <article class="admin-stat"><span><i class="bi bi-bag-check"></i> Pedidos registrados</span><strong
                        id="totalOrders">0</strong></article>
                <article class="admin-stat"><span><i class="bi bi-file-earmark-text"></i> Orçamentos
                        registrados</span><strong id="totalQuotes">0</strong></article>
            </section>
            <section class="perfil-card admin-list-card">
                <div class="admin-section-heading">
                    <div>
                        <h2>Histórico de pedidos</h2>
                        <p>Pedidos associados às contas cadastradas neste navegador.</p>
                    </div><span class="admin-count" id="ordersCount">0</span>
                </div>
                <div class="admin-filter"><i class="bi bi-search"></i><input id="orderSearch" type="search"
                        placeholder="Buscar por cliente, produto ou status"></div>
                <div id="adminOrders" class="admin-record-list">
                    <div class="perfil-empty"><i class="bi bi-bag-x"></i><strong>Nenhum pedido
                            registrado</strong><span>Quando houver pedidos salvos para os clientes, eles aparecerão
                            aqui.</span></div>
                </div>
            </section>
            <section class="perfil-card admin-list-card">
                <div class="admin-section-heading">
                    <div>
                        <h2>Orçamentos dos clientes</h2>
                        <p>Solicitações, valores estimados e situação de cada orçamento.</p>
                    </div><span class="admin-count" id="quotesCount">0</span>
                </div>
                <div class="admin-filter"><i class="bi bi-search"></i><input id="quoteSearch" type="search"
                        placeholder="Buscar por cliente, descrição ou status"></div>
                <div id="adminQuotes" class="admin-record-list">
                    <div class="perfil-empty"><i class="bi bi-clipboard2-check"></i><strong>Nenhum orçamento
                            registrado</strong><span>Quando houver solicitações salvas para os clientes, elas aparecerão
                            aqui.</span></div>
                </div>
            </section>
            <p class="perfil-demo-note"><i class="bi bi-info-circle"></i> Demonstração local: os dados são lidos do
                localStorage deste navegador. Não há sincronização entre dispositivos, nem controle de acesso seguro no
                servidor. A área real deverá usar sessões PHP e banco de dados.</p>
        </div>
    </main>
    <script src="admin.js"></script>
</body>

</html>