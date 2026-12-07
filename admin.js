(function () {
    const read = (key, fallback) => {
        try { return JSON.parse(localStorage.getItem(key) || JSON.stringify(fallback)); }
        catch (error) { return fallback; }
    };
    let users = read('usuarios', null);
    if (!Array.isArray(users)) {
        const oldUser = read('usuario', null);
        users = oldUser && oldUser.email ? [oldUser] : [];
        if (users.length) localStorage.setItem('usuarios', JSON.stringify(users));
    }
    const session = localStorage.getItem('usuarioLogado');
    const current = users.find(user => String(user.email || '').toLowerCase() === String(session || '').toLowerCase());
    if (!current || Number(current.tipo_usuario) !== 1) {
        alert('Acesso permitido somente para a conta demonstrativa de administrador.');
        window.location.href = 'perfil.php';
        return;
    }
    const $ = id => document.getElementById(id);
    const orders = [];
    const quotes = [];
    users.forEach(user => {
        const email = String(user.email || '');
        const name = String(user.nome || 'Cliente');
        const userOrders = read('pedidos_' + email, []);
        const userQuotes = read('orcamentos_' + email, []);
        if (Array.isArray(userOrders)) userOrders.forEach((item, index) => orders.push({ ...item, _cliente: name, _email: email, _index: index }));
        if (Array.isArray(userQuotes)) userQuotes.forEach((item, index) => quotes.push({ ...item, _cliente: name, _email: email, _index: index }));
    });
    $('totalClients').textContent = users.filter(user => Number(user.tipo_usuario) !== 1).length;
    $('totalOrders').textContent = orders.length;
    $('totalQuotes').textContent = quotes.length;
    $('ordersCount').textContent = orders.length;
    $('quotesCount').textContent = quotes.length;

    function text(value, fallback = 'Não informado') {
        if (value === undefined || value === null || value === '') return fallback;
        return String(value);
    }
    function money(value) {
        if (value === undefined || value === null || value === '') return '';
        if (typeof value === 'number') return value.toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' });
        const raw = String(value);
        return raw.toLowerCase().includes('r$') ? raw : 'R$ ' + raw;
    }
    function render(containerId, items, type, query) {
        const container = $(containerId);
        const filtered = items.filter(item => [item._cliente, item._email, item.nome, item.titulo, item.descricao, item.status, item.produto]
            .join(' ').toLowerCase().includes(query.toLowerCase()));
        container.innerHTML = '';
        if (!filtered.length) {
            const empty = document.createElement('div');
            empty.className = 'perfil-empty';
            const icon = document.createElement('i'); icon.className = type === 'pedido' ? 'bi bi-bag-x' : 'bi bi-clipboard2-check';
            const strong = document.createElement('strong'); strong.textContent = query ? 'Nenhum resultado encontrado' : (type === 'pedido' ? 'Nenhum pedido registrado' : 'Nenhum orçamento registrado');
            const span = document.createElement('span'); span.textContent = query ? 'Tente pesquisar por outro termo.' : 'Os registros dos clientes aparecerão aqui quando forem salvos.';
            empty.append(icon, strong, span); container.appendChild(empty); return;
        }
        filtered.forEach(item => {
            const card = document.createElement('article'); card.className = 'admin-record';
            const top = document.createElement('div'); top.className = 'admin-record-top';
            const title = document.createElement('strong'); title.textContent = text(item.nome || item.titulo || item.produto || item.descricao, type === 'pedido' ? 'Pedido' : 'Solicitação de orçamento');
            const status = document.createElement('span'); status.className = 'admin-status'; status.textContent = text(item.status, 'Em análise');
            top.append(title, status);
            const meta = document.createElement('div'); meta.className = 'admin-record-meta';
            const details = [
                'Cliente: ' + item._cliente,
                'E-mail: ' + item._email,
                item.data ? 'Data: ' + item.data : '',
                item.valor ? 'Valor: ' + money(item.valor) : '',
                item.quantidade ? 'Quantidade: ' + item.quantidade : ''
            ].filter(Boolean);
            meta.textContent = details.join('  •  ');
            card.append(top, meta);
            if (item.descricao && (item.nome || item.titulo || item.produto)) {
                const description = document.createElement('p'); description.className = 'admin-record-description'; description.textContent = item.descricao; card.appendChild(description);
            }
            container.appendChild(card);
        });
    }
    function refresh() {
        render('adminOrders', orders, 'pedido', $('orderSearch').value);
        render('adminQuotes', quotes, 'orcamento', $('quoteSearch').value);
    }
    $('orderSearch').addEventListener('input', refresh);
    $('quoteSearch').addEventListener('input', refresh);
    refresh();
    $('adminLogout').addEventListener('click', event => {
        event.preventDefault(); localStorage.removeItem('usuarioLogado'); window.location.href = 'login.php';
    });
})();
