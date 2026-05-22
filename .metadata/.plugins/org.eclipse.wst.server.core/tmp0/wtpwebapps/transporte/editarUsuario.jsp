<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Sistema Logística | Editar Usuário</title>

    <style>
        :root {
            --bg: #0a0a0f;
            --panel: #121218;
            --text: #e6e6e6;
            --border: #1c1c24;
            --primary: #3b82f6;
            --error: #ef4444;
            --success: #22c55e;
        }

        body {
            background: var(--bg);
            font-family: 'Segoe UI', Arial, sans-serif;
            color: var(--text);
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .container {
            width: 100%;
            max-width: 550px;
            padding: 20px;
        }

        .card {
            background: var(--panel);
            padding: 30px;
            border-radius: 12px;
            border: 1px solid var(--border);
            box-shadow: 0 10px 25px rgba(0,0,0,0.5);
        }

        h2 {
            margin-top: 0;
            color: var(--text);
            font-size: 1.5rem;
            border-bottom: 1px solid var(--border);
            padding-bottom: 10px;
            margin-bottom: 20px;
        }

        /* INPUTS E SELECTS */
        label {
            display: block;
            margin-bottom: 6px;
            font-size: 13px;
            color: #aaa;
            font-weight: 600;
        }

        input, select {
            width: 100%;
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 8px;
            border: 1px solid var(--border);
            background: #0f0f14;
            color: var(--text);
            box-sizing: border-box; /* Garante que o padding não quebre a largura */
            transition: border-color 0.3s;
        }

        input:focus, select:focus {
            border-color: var(--primary);
            outline: none;
        }

        /* GRID */
        .grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }

        /* BOTÕES */
        .btn-salvar {
            width: 100%;
            padding: 12px;
            background: var(--primary);
            border: none;
            color: white;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: filter 0.3s;
        }

        .btn-salvar:hover {
            filter: brightness(1.2);
        }

        .btn-voltar {
            display: inline-flex;
            align-items: center;
            margin-bottom: 15px;
            color: var(--primary);
            text-decoration: none;
            font-size: 14px;
            transition: opacity 0.3s;
        }

        .btn-voltar:hover {
            opacity: 0.8;
        }

        /* MENSAGENS */
        .error-msg {
            background: rgba(239, 68, 68, 0.1);
            color: var(--error);
            padding: 10px;
            border-radius: 6px;
            border: 1px solid var(--error);
            margin-bottom: 20px;
            text-align: center;
            font-size: 14px;
        }

        .info-hint {
            font-size: 11px;
            color: #666;
            margin-top: -10px;
            margin-bottom: 15px;
        }

        /* RESPONSIVIDADE */
        @media (max-width: 600px) {
            .grid-2 {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <div class="card">
        
        <a href="UsuarioServlet?action=listar" class="btn-voltar">
            <span style="margin-right: 8px;">⬅</span> Voltar para Listagem
        </a>

        <h2>Editar Perfil de Usuário</h2>

        <!-- Exibição de Erros do Servlet -->
        <c:if test="${not empty erro}">
            <div class="error-msg">${erro}</div>
        </c:if>

        <!-- Verifica se o objeto usuário foi passado pelo Servlet -->
        <c:if test="${not empty usuario}">
            <form action="UsuarioServlet" method="post" onsubmit="return validarForm()">
                <!-- Campos Ocultos para controle -->
                <input type="hidden" name="action" value="atualizar">
                <input type="hidden" name="id" value="${usuario.id}">

                <label for="nome">NOME COMPLETO</label>
                <input type="text" id="nome" name="nome" value="${usuario.nome}" required>

                <label for="email">E-MAIL / LOGIN</label>
                <input type="email" id="email" name="email" value="${usuario.email}" required>

                <div class="grid-2">
                    <div>
                        <label for="pais">PAÍS</label>
                        <select id="pais" name="pais" required>
                            <option value="">Selecione...</option>
                            <option value="Brasil" ${usuario.pais == 'Brasil' ? 'selected' : ''}>Brasil</option>
                            <option value="Portugal" ${usuario.pais == 'Portugal' ? 'selected' : ''}>Portugal</option>
                            <option value="Outros" ${usuario.pais == 'Outros' ? 'selected' : ''}>Outros</option>
                        </select>
                    </div>
                    <div>
                        <label for="role">NÍVEL DE ACESSO</label>
                        <select id="role" name="role" required>
                            <option value="USER" ${usuario.role == 'USER' ? 'selected' : ''}>USER (Padrão)</option>
                            <option value="ADMIN" ${usuario.role == 'ADMIN' ? 'selected' : ''}>ADMIN (Total)</option>
                            <option value="CONTADOR" ${usuario.role == 'CONTADOR' ? 'selected' : ''}>CONTADOR</option>
                        </select>
                    </div>
                </div>

                <label for="password">NOVA SENHA</label>
                <input type="password" id="password" name="password" placeholder="••••••••" autocomplete="new-password">
                <div class="info-hint">Deixe em branco para manter a senha atual registrada no banco.</div>

                <button type="submit" class="btn-salvar">Atualizar Cadastro</button>
            </form>
        </c:if>

        <!-- Fallback caso o ID não exista no banco local -->
        <c:if test="${empty usuario}">
            <div class="error-msg">
                <strong>Atenção:</strong> Usuário não localizado ou ID inválido.
            </div>
        </c:if>

    </div>
</div>

<script>
    function validarForm() {
        const nome = document.getElementById("nome").value;
        const email = document.getElementById("email").value;
        const role = document.getElementById("role").value;

        if (nome.trim().length < 3) {
            alert("O nome precisa de pelo menos 3 caracteres.");
            return false;
        }

        if (!email.includes("@") || email.length < 5) {
            alert("Insira um endereço de e-mail válido.");
            return false;
        }

        // Exemplo de confirmação para alteração de Admin
        if (role === "ADMIN") {
            return confirm("Você está atribuindo poderes de ADMINISTRADOR a este usuário. Confirma?");
        }

        return true;
    }
</script>

</body>
</html>