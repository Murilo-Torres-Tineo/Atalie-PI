const loginForm = document.getElementById("loginForm");

function obterUsuarios() {
    try {
        const usuarios = JSON.parse(localStorage.getItem("usuarios") || "[]");

        if (Array.isArray(usuarios)) {
            return usuarios;
        }
    } catch (error) {
        console.error("Erro ao carregar usuários:", error);
    }

    return [];
}

if (loginForm) {
    loginForm.addEventListener("submit", function (event) {
        event.preventDefault();

        const email = document.getElementById("email").value.trim();
        const senha = document.getElementById("senha").value;

        const usuarios = obterUsuarios();

        const usuarioEncontrado = usuarios.find(usuario =>
            String(usuario.email || "").trim().toLowerCase() === email.toLowerCase() &&
            usuario.senha === senha
        );

        if (!usuarioEncontrado) {
            alert("E-mail ou senha incorretos.");
            return;
        }

        localStorage.setItem("usuarioLogado", usuarioEncontrado.email);

        alert("Login realizado com sucesso!");

        window.location.href = "home.php";
    });
}