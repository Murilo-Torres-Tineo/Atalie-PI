(function () {
    const read = (key, fallback) => {
        try { return JSON.parse(localStorage.getItem(key) || JSON.stringify(fallback)); }
        catch (error) { return fallback; }
    };

    let usuarios = read('usuarios', null);
    if (!Array.isArray(usuarios)) {
        const legado = read('usuario', null);
        usuarios = legado && legado.email ? [legado] : [];
        if (usuarios.length) localStorage.setItem('usuarios', JSON.stringify(usuarios));
    }

    const sessao = localStorage.getItem('usuarioLogado');
    let usuario = usuarios.find(item => String(item.email || '').toLowerCase() === String(sessao || '').toLowerCase());
    // Compatibilidade com sessões antigas que armazenavam apenas "true".
    if (!usuario && sessao === 'true') usuario = read('usuario', null);
    if (!usuario) {
        alert('Faça login para acessar seu perfil.');
        window.location.href = 'login.php';
        return;
    }

    const $ = id => document.getElementById(id);
    const endereco = usuario.endereco || {};
    const admin = Number(usuario.tipo_usuario) === 1;
    const nome = usuario.nome || 'Cliente';
    $('welcomeName').textContent = nome;
    $('welcomeEmail').textContent = usuario.email || '';
    $('avatarInitials').textContent = nome.trim().split(/\s+/).slice(0, 2).map(p => p[0]).join('').toUpperCase();
    $('roleBadge').innerHTML = admin ? '<i class="bi bi-shield-check"></i> Administrador' : '<i class="bi bi-person"></i> Cliente';
    if (admin) $('adminCard').hidden = false;

    const fields = {
        profileName: usuario.nome, profileEmail: usuario.email, profilePhone: usuario.telefone,
        profileCep: endereco.cep, profileUf: endereco.uf, profileStreet: endereco.logradouro,
        profileNumber: endereco.numero, profileComplement: endereco.complemento,
        profileDistrict: endereco.bairro, profileCity: endereco.cidade
    };
    Object.entries(fields).forEach(([id, value]) => { $(id).value = value || ''; });

    function salvarUsuario() {
        const index = usuarios.findIndex(item => item === usuario || String(item.email || '').toLowerCase() === String(usuario.email || '').toLowerCase());
        if (index >= 0) usuarios[index] = usuario;
        localStorage.setItem('usuarios', JSON.stringify(usuarios));
        localStorage.setItem('usuario', JSON.stringify(usuario));
    }

    $('profileForm').addEventListener('submit', event => {
        event.preventDefault();
        const emailNovo = $('profileEmail').value.trim();
        if (!emailNovo) return;
        const conflito = usuarios.some(item => item !== usuario && String(item.email || '').toLowerCase() === emailNovo.toLowerCase());
        if (conflito) { alert('Este e-mail já está sendo usado por outra conta.'); return; }
        const emailAntigo = usuario.email;
        usuario.nome = $('profileName').value.trim();
        usuario.email = emailNovo;
        usuario.telefone = $('profilePhone').value.trim();
        usuario.endereco = {
            cep: $('profileCep').value.trim(), uf: $('profileUf').value.trim().toUpperCase(),
            logradouro: $('profileStreet').value.trim(), numero: $('profileNumber').value.trim(),
            complemento: $('profileComplement').value.trim(), bairro: $('profileDistrict').value.trim(),
            cidade: $('profileCity').value.trim()
        };
        salvarUsuario();
        if (emailAntigo !== emailNovo) localStorage.setItem('usuarioLogado', emailNovo);
        $('welcomeName').textContent = usuario.nome;
        $('welcomeEmail').textContent = usuario.email;
        $('avatarInitials').textContent = usuario.nome.split(/\s+/).slice(0, 2).map(p => p[0]).join('').toUpperCase();
        alert('Seus dados foram atualizados neste navegador.');
    });

    $('passwordForm').addEventListener('submit', event => {
        event.preventDefault();
        const atual = $('currentPassword').value;
        const nova = $('newPassword').value;
        if (atual !== usuario.senha) { alert('A senha atual não confere.'); return; }
        if (nova.length < 6) { alert('A nova senha deve ter pelo menos 6 caracteres.'); return; }
        if (nova !== $('confirmPassword').value) { alert('A confirmação da nova senha não confere.'); return; }
        usuario.senha = nova;
        salvarUsuario();
        $('passwordForm').reset();
        alert('Senha alterada neste navegador.');
    });

    renderList('ordersList', read('pedidos_' + usuario.email, []), 'Nenhum pedido por enquanto');
    renderList('quotesList', read('orcamentos_' + usuario.email, []), 'Nenhum orçamento por enquanto');

    function renderList(containerId, items, emptyText) {
        const container = $(containerId);
        if (!Array.isArray(items) || !items.length) return;
        container.className = 'perfil-records';
        container.innerHTML = '';
        items.forEach(item => {
            const row = document.createElement('article');
            row.className = 'perfil-record';
            const title = document.createElement('strong');
            title.textContent = item.nome || item.titulo || item.descricao || (containerId === 'ordersList' ? 'Pedido' : 'Solicitação');
            const detail = document.createElement('span');
            detail.textContent = [item.data, item.valor ? 'R$ ' + item.valor : '', item.status || 'Em análise'].filter(Boolean).join(' • ');
            row.append(title, detail);
            container.appendChild(row);
        });
    }

    // Consulta de CEP pela API pública ViaCEP (não exige chave).
    const cepInput = $('profileCep');
    const cepButton = $('buscarCep');
    const cepFeedback = $('cepFeedback');
    function formatarCep(valor) {
        const numeros = String(valor || '').replace(/\D/g, '').slice(0, 8);
        return numeros.length > 5 ? numeros.slice(0, 5) + '-' + numeros.slice(5) : numeros;
    }
    cepInput.addEventListener('input', () => { cepInput.value = formatarCep(cepInput.value); });
    async function consultarCep() {
        const cep = cepInput.value.replace(/\D/g, '');
        if (cep.length !== 8) {
            cepFeedback.textContent = 'Informe um CEP válido com 8 números.';
            cepFeedback.dataset.state = 'error';
            return;
        }
        cepButton.disabled = true;
        cepButton.textContent = 'Buscando...';
        cepFeedback.textContent = 'Consultando ViaCEP...';
        cepFeedback.dataset.state = '';
        try {
            const resposta = await fetch(`https://viacep.com.br/ws/${cep}/json/`, { headers: { Accept: 'application/json' } });
            if (!resposta.ok) throw new Error('Falha na consulta');
            const dados = await resposta.json();
            if (dados.erro) {
                cepFeedback.textContent = 'CEP não encontrado. Confira os números.';
                cepFeedback.dataset.state = 'error';
                return;
            }
            $('profileStreet').value = dados.logradouro || '';
            $('profileDistrict').value = dados.bairro || '';
            $('profileCity').value = dados.localidade || '';
            $('profileUf').value = dados.uf || '';
            cepFeedback.textContent = 'Endereço preenchido! Confira o número e o complemento.';
            cepFeedback.dataset.state = 'success';
            $('profileNumber').focus();
        } catch (error) {
            cepFeedback.textContent = 'Não foi possível consultar o CEP. Verifique sua conexão e tente novamente.';
            cepFeedback.dataset.state = 'error';
        } finally {
            cepButton.disabled = false;
            cepButton.textContent = 'Buscar';
        }
    }
    cepButton.addEventListener('click', consultarCep);
    cepInput.addEventListener('blur', () => {
        if (cepInput.value.replace(/\D/g, '').length === 8) consultarCep();
    });

    $('logoutLink').addEventListener('click', event => {
        event.preventDefault();
        localStorage.removeItem('usuarioLogado');
        window.location.href = 'login.php';
    });
})();
