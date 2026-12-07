<div class="chat-widget">

    <!-- Botão flutuante -->
    <button class="chat-toggle" id="chatToggle" aria-label="Abrir atendimento">
        <i class="bi bi-stars"></i>
    </button>

    <!-- Janela do chat -->
    <div class="chat-window" id="chatWindow">

        <!-- Cabeçalho -->
        <div class="chat-header">

            <div class="chat-header-info">
                <div class="chat-avatar">
                    <i class="bi bi-stars"></i>
                </div>

                <div>
                    <h3>Assistente Virtual</h3>
                    <span>Ateliê LM Criações</span>
                </div>
            </div>

            <div class="chat-header-actions">

                <button id="chatMinimize" aria-label="Minimizar chat">
                    <i class="bi bi-dash-lg"></i>
                </button>

                <button id="chatClose" aria-label="Fechar chat">
                    <i class="bi bi-x-lg"></i>
                </button>

            </div>

        </div>

        <!-- Mensagens -->
        <div class="chat-messages" id="chatMessages">

            <div class="chat-message ai">
                <div class="message-avatar">
                    <i class="bi bi-stars"></i>
                </div>

                <div class="message-content">
                    <p>
                        Olá! Seja bem-vindo ao Ateliê LM Criações!
                    </p>

                    <p>
                        Sou a assistente virtual do ateliê. Como posso ajudar você hoje?
                    </p>
                </div>
            </div>

        </div>

        <!-- Campo de envio -->
        <form class="chat-input-area" id="chatForm">

            <input
                type="text"
                id="chatInput"
                placeholder="Digite sua mensagem..."
                autocomplete="off"
                required>

            <button type="submit" aria-label="Enviar mensagem">
                <i class="bi bi-send-fill"></i>
            </button>

        </form>

        <div class="chat-footer">
            Atendimento virtual • Ateliê LM Criações
        </div>

    </div>

</div>