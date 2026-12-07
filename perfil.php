<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Meu Perfil | Ateliê LM Criações</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
</head>

<body class="perfil-page">
    <header class="perfil-sidebar">
        <nav>
            <a href="index.php" aria-label="Voltar à vitrine"><img class="logo"
                    src="https://imglink.cc/cdn/tSysD6IzB-.jpg" alt="Logo Ateliê LM Criações"></a>
            <p class="Texto-P">Feito com carinho, pensado para você!</p>
            <div class="menu">
                <a href="index.php"><i class="bi bi-house"></i> Vitrine</a>
                <a href="produto.php"><i class="bi bi-bag"></i> Produtos</a>
                <a href="servicos.php"><i class="bi bi-stars"></i> Serviços</a>
                <a href="perfil.php" class="ativo"><i class="bi bi-person-circle"></i> Meu perfil</a>
                <a href="contato.php"><i class="bi bi-chat-dots"></i> Contato</a>
                <a href="#" id="logoutLink"><i class="bi bi-box-arrow-left"></i> Sair</a>
            </div>
        </nav>
    </header>

    <main class="perfil-main">
        <div class="perfil-wrap">
            <div class="perfil-heading">
                <div>
                    <span class="perfil-eyebrow">SUA CONTA</span>
                    <h1>Meu perfil</h1>
                    <p>Gerencie seus dados e acompanhe suas atividades no ateliê.</p>
                </div>
                <span class="perfil-role" id="roleBadge"><i class="bi bi-person"></i> Cliente</span>
            </div>

            <section class="perfil-welcome">
                <div class="perfil-avatar" id="avatarInitials">LM</div>
                <div>
                    <span>Bem-vindo(a) de volta,</span>
                    <h2 id="welcomeName">Seu nome</h2>
                    <p id="welcomeEmail">seuemail@email.com</p>
                </div>
            </section>

            <div class="perfil-grid">
                <section class="perfil-card perfil-card-dados">
                    <div class="perfil-card-title">
                        <div><span class="perfil-icon"><i class="bi bi-person-vcard"></i></span>
                            <div>
                                <h2>Dados pessoais</h2>
                                <p>Mantenha suas informações atualizadas.</p>
                            </div>
                        </div>
                    </div>
                    <form id="profileForm" class="perfil-form">
                        <label>Nome completo<input id="profileName" type="text" required maxlength="100"></label>
                        <label>E-mail<input id="profileEmail" type="email" required maxlength="100"></label>
                        <label>Telefone / WhatsApp<input id="profilePhone" type="tel" maxlength="20"></label>
                        <div class="perfil-subtitle">Endereço</div>
                        <div class="perfil-fields-2">
                            <label>CEP<div class="perfil-cep-control"><input id="profileCep" type="text"
                                        inputmode="numeric" autocomplete="postal-code" maxlength="9"
                                        placeholder="00000-000"><button type="button" id="buscarCep"
                                        class="perfil-cep-button">Buscar</button></div><small id="cepFeedback"
                                    class="perfil-cep-feedback" aria-live="polite">Digite o CEP para preencher o
                                    endereço automaticamente.</small></label>
                            <label>Estado (UF)<input id="profileUf" type="text" maxlength="2"></label>
                        </div>
                        <label>Logradouro<input id="profileStreet" type="text" maxlength="100"></label>
                        <div class="perfil-fields-2">
                            <label>Número<input id="profileNumber" type="text" maxlength="15"></label>
                            <label>Complemento<input id="profileComplement" type="text" maxlength="100"></label>
                        </div>
                        <div class="perfil-fields-2">
                            <label>Bairro<input id="profileDistrict" type="text" maxlength="80"></label>
                            <label>Cidade<input id="profileCity" type="text" maxlength="80"></label>
                        </div>
                        <button class="perfil-button" type="submit"><i class="bi bi-check2"></i> Salvar
                            alterações</button>
                    </form>
                </section>

                <div class="perfil-column">
                    <section class="perfil-card">
                        <div class="perfil-card-title">
                            <div><span class="perfil-icon"><i class="bi bi-shield-lock"></i></span>
                                <div>
                                    <h2>Segurança</h2>
                                    <p>Atualize sua senha de acesso.</p>
                                </div>
                            </div>
                        </div>
                        <form id="passwordForm" class="perfil-form">
                            <label>Senha atual<input id="currentPassword" type="password" required
                                    autocomplete="current-password"></label>
                            <label>Nova senha<input id="newPassword" type="password" required minlength="6"
                                    autocomplete="new-password"></label>
                            <label>Confirmar nova senha<input id="confirmPassword" type="password" required
                                    minlength="6" autocomplete="new-password"></label>
                            <button class="perfil-button perfil-button-outline" type="submit">Alterar senha</button>
                        </form>
                    </section>

                    <section class="perfil-card" id="adminCard" hidden>
                        <div class="perfil-card-title">
                            <div><span class="perfil-icon"><i class="bi bi-gear"></i></span>
                                <div>
                                    <h2>Área administrativa</h2>
                                    <p>Consulte os pedidos e orçamentos registrados neste navegador.</p>
                                </div>
                            </div>
                        </div>
                        <div class="perfil-shortcuts">
                            <a href="admin.php"><i class="bi bi-clipboard-data"></i><span>Pedidos e orçamentos</span><i
                                    class="bi bi-arrow-up-right"></i></a>
                            <a href="produto.php"><i class="bi bi-bag"></i><span>Visualizar produtos</span><i
                                    class="bi bi-arrow-up-right"></i></a>
                            <a href="servicos.php"><i class="bi bi-stars"></i><span>Visualizar serviços</span><i
                                    class="bi bi-arrow-up-right"></i></a>
                            <a href="contato.php"><i class="bi bi-chat-dots"></i><span>Contato</span><i
                                    class="bi bi-arrow-up-right"></i></a>
                        </div>
                        <p class="perfil-note">Área demonstrativa: os registros são lidos do armazenamento local deste
                            navegador.</p>
                    </section>
                </div>

                <section class="perfil-card">
                    <div class="perfil-card-title">
                        <div><span class="perfil-icon"><i class="bi bi-box-seam"></i></span>
                            <div>
                                <h2>Meus pedidos</h2>
                                <p>Acompanhe suas compras e encomendas.</p>
                            </div>
                        </div>
                    </div>
                    <div id="ordersList" class="perfil-empty"><i class="bi bi-bag-x"></i><strong>Nenhum pedido por
                            enquanto</strong><span>Quando houver pedidos associados à sua conta, eles aparecerão
                            aqui.</span></div>
                </section>

                <section class="perfil-card">
                    <div class="perfil-card-title">
                        <div><span class="perfil-icon"><i class="bi bi-file-earmark-text"></i></span>
                            <div>
                                <h2>Meus orçamentos</h2>
                                <p>Consulte suas solicitações e seus status.</p>
                            </div>
                        </div>
                    </div>
                    <div id="quotesList" class="perfil-empty"><i class="bi bi-clipboard2-check"></i><strong>Nenhum
                            orçamento por enquanto</strong><span>Suas solicitações de orçamento serão exibidas nesta
                            área.</span></div>
                </section>
            </div>
            <p class="perfil-demo-note"><i class="bi bi-info-circle"></i> Modo demonstrativo: os dados desta tela ficam
                salvos somente neste navegador. Ainda não há sincronização entre dispositivos nem autenticação segura no
                servidor.</p>
        </div>
    </main>
    <script src="perfil.js"></script>
</body>

</html>