const cadastroForm = document.getElementById("cadastroForm");

function obterUsuarios() {
    try {
        const lista = JSON.parse(localStorage.getItem("usuarios") || "null");
        if (Array.isArray(lista)) return lista;
    } catch (error) { }

    // Migra a conta única da versão anterior sem apagá-la.
    try {
        const antiga = JSON.parse(localStorage.getItem("usuario") || "null");
        if (antiga && antiga.email) {
            const lista = [antiga];
            localStorage.setItem("usuarios", JSON.stringify(lista));
            return lista;
        }
    } catch (error) { }
    return [];
}

if (cadastroForm) {
    cadastroForm.addEventListener("submit", function (event) {
        event.preventDefault();
        if (!cadastroForm.checkValidity()) {
            cadastroForm.reportValidity();
            return;
        }

        const nome = document.getElementById("nome").value.trim();
        const email = document.getElementById("email").value.trim();
        const telefone = document.getElementById("telefone").value.trim();
        const senha = document.getElementById("senha").value;
        const confirmarSenha = document.getElementById("confirmarSenha").value;

        if (senha !== confirmarSenha) {
            alert("As senhas precisam ser iguais.");
            return;
        }

        const usuarios = obterUsuarios();
        const emailExiste = usuarios.some(usuario =>
            String(usuario.email || "").trim().toLowerCase() === email.toLowerCase()
        );
        if (emailExiste) {
            alert("Já existe uma conta cadastrada com este e-mail. Use outro e-mail ou entre na conta existente.");
            return;
        }

        usuarios.push({
            nome, email, telefone, senha,
            tipo_usuario: 1,
            endereco: { cep: "", logradouro: "", numero: "", complemento: "", bairro: "", cidade: "", uf: "" }
        });
        localStorage.setItem("usuarios", JSON.stringify(usuarios));
        // Mantém compatibilidade com páginas antigas que ainda leem a chave singular.
        localStorage.setItem("usuario", JSON.stringify(usuarios[usuarios.length - 1]));

        alert("Cadastro realizado com sucesso! Faça login para acessar o site.");
        window.location.href = "login.php";
    });
}