<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Sistema Logística | Novo Usuário</title>
    <style>
        :root {
            --bg: #0a0a0f;
            --panel: #121218;
            --text: #e6e6e6;
            --input-text: #cccccc;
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

        .container { width: 100%; max-width: 550px; padding: 20px; }

        .card {
            background: var(--panel);
            padding: 30px;
            border-radius: 12px;
            border: 1px solid var(--border);
            box-shadow: 0 10px 25px rgba(0,0,0,0.5);
        }

        h2 {
            margin-top: 0;
            font-size: 1.5rem;
            border-bottom: 1px solid var(--border);
            padding-bottom: 10px;
            margin-bottom: 20px;
        }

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
            background: #16161d;
            color: var(--input-text);
            font-size: 14px;
            box-sizing: border-box;
            transition: all 0.3s;
        }

        input:focus, select:focus {
            border-color: var(--primary);
            color: #ffffff; 
            outline: none;
            background: #1c1c26;
        }

        .grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }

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
            margin-top: 10px;
        }

        .btn-salvar:hover { filter: brightness(1.2); }

        .btn-voltar {
            display: inline-flex;
            align-items: center;
            margin-bottom: 15px;
            color: var(--primary);
            text-decoration: none;
            font-size: 14px;
        }

        .msg {
            padding: 10px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
            font-size: 14px;
        }
        .error-msg { background: rgba(239, 68, 68, 0.1); color: var(--error); border: 1px solid var(--error); }
        .success-msg { background: rgba(34, 197, 94, 0.1); color: var(--success); border: 1px solid var(--success); }

        @media (max-width: 600px) { .grid-2 { grid-template-columns: 1fr; } }
    </style>
</head>
<body>

<div class="container">
    <div class="card">
        
        <!-- ROTA CORRIGIDA PARA O SERVLET -->
        <a href="UsuarioServlet?action=listar" class="btn-voltar">
            <span style="margin-right: 8px;">⬅</span> Voltar para Listagem
        </a>

        <h2>Novo Cadastro</h2>

        <c:if test="${not empty erro}">
            <div class="msg error-msg">${erro}</div>
        </c:if>

        <c:if test="${param.sucesso == '1'}">
            <div class="msg success-msg">Usuário cadastrado com sucesso!</div>
        </c:if>

        <form action="UsuarioServlet" method="post" onsubmit="return validarForm()">
            
            <!-- CAMPO ESSENCIAL PARA O SWITCH DO SERVLET -->
            <input type="hidden" name="action" value="salvar">

            <label for="nome">NOME COMPLETO</label>
            <input type="text" id="nome" name="nome" placeholder="Digite o nome" required>

            <label for="email">E-MAIL / LOGIN</label>
            <input type="email" id="email" name="email" placeholder="exemplo@email.com" required>

            <div class="grid-2">
                <div>
                    <label for="pais">PAÍS</label>
                    <select id="pais" name="pais" required>
                        <option value="">Selecione...</option>
                        <option value="Brasil">Brasil</option>
                        <option value="Portugal">Portugal</option>
                        <option value="Argentina">Argentina</option>
                        <option value="Outros">Outros</option>
                    </select>
                </div>
                <div>
                    <label for="role">NÍVEL DE ACESSO</label>
                    <select id="role" name="role" required>
                        <option value="USER">USER (Padrão)</option>
                        <option value="ADMIN">ADMIN (Total)</option>
                        <option value="CONTADOR">CONTADOR</option>
                    </select>
                </div>
            </div>

            <label for="senha">SENHA DE ACESSO</label>
            <input type="password" id="senha" name="senha" placeholder="••••••••" required>

            <button type="submit" class="btn-salvar">Finalizar Cadastro</button>
        </form>
    </div>
</div>

<script>
    function validarForm() {
        const nome = document.getElementById("nome").value;
        if (nome.trim().length < 3) {
            alert("O nome precisa de pelo menos 3 caracteres.");
            return false;
        }
        return true;
    }
</script>

</body>
</html>