
const chatToggle = document.getElementById("chatToggle");
const chatWindow = document.getElementById("chatWindow");
const chatClose = document.getElementById("chatClose");
const chatMinimize = document.getElementById("chatMinimize");

const chatForm = document.getElementById("chatForm");
const chatInput = document.getElementById("chatInput");
const chatMessages = document.getElementById("chatMessages");

// Abrir e fechar o chat
chatToggle.addEventListener("click", function () {

    chatWindow.style.display = "flex";
    chatToggle.style.display = "none";

});

// Fechar o chat
chatClose.addEventListener("click", function () {

    chatWindow.style.display = "none";
    chatToggle.style.display = "flex";

});

// Minimizar o chat
chatMinimize.addEventListener("click", function () {

    chatWindow.style.display = "none";
    chatToggle.style.display = "flex";

});

// Enviar mensagem
chatForm.addEventListener("submit", function (event) {

    event.preventDefault();

    const mensagem = chatInput.value.trim();

    if (mensagem === "") {
        return;
    }

    // Criar mensagem do usuário
    const mensagemUsuario = document.createElement("div");

    mensagemUsuario.classList.add("chat-message", "user");

    const conteudo = document.createElement("div");

    conteudo.classList.add("message-content");
    conteudo.textContent = mensagem;

    mensagemUsuario.appendChild(conteudo);

    chatMessages.appendChild(mensagemUsuario);

    // Limpar campo
    chatInput.value = "";

    // Rolar para a última mensagem
    chatMessages.scrollTop = chatMessages.scrollHeight;

});
