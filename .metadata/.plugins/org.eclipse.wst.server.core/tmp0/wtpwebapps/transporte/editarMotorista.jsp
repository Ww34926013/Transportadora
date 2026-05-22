<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">

<title>Editar Motorista</title>

<style>

:root{
    --bg:#0a0a0f;
    --panel:#121218;
    --border:#1c1c24;
    --text:#e6e6e6;
    --primary:#3b82f6;
}

body{
    background:var(--bg);
    color:var(--text);
    font-family:'Segoe UI',sans-serif;
    display:flex;
    justify-content:center;
    align-items:center;
    min-height:100vh;
    margin:0;
}

.card{
    width:900px;
    background:var(--panel);
    padding:30px;
    border-radius:12px;
    border:1px solid var(--border);
    box-sizing:border-box;
}

/* BOTÃO VOLTAR */
.voltar{
    display:inline-block;
    margin-bottom:15px;
    color:#3b82f6;
    text-decoration:none;
    font-weight:bold;
}

.voltar:hover{
    text-decoration:underline;
}

/* ERRO */
.erro{
    background:rgba(239,68,68,.15);
    border:1px solid #ef4444;
    color:#ef4444;
    padding:10px;
    border-radius:8px;
    margin-bottom:15px;
    font-weight:bold;
}

.grid-2{
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:15px;
}

.grid-3{
    display:grid;
    grid-template-columns:1fr 1fr 1fr;
    gap:15px;
}

input,select{
    width:100%;
    padding:12px;
    border-radius:8px;
    border:1px solid var(--border);
    background:#16161d;
    color:#fff;
    margin-bottom:15px;
    box-sizing:border-box;
}

button{
    width:100%;
    padding:12px;
    border:none;
    border-radius:8px;
    background:var(--primary);
    color:white;
    font-weight:bold;
    cursor:pointer;
    margin-top:10px;
}

label{
    display:block;
    margin-bottom:6px;
    color:#aaa;
}

button:hover{
    opacity:0.9;
}

</style>

</head>

<body>

<div class="card">

<!-- VOLTAR -->
<a href="MotoristaServlet?action=listar"
   class="voltar">

    ← Voltar para lista

</a>

<h2>Editar Motorista</h2>

<!-- ERRO (AQUI ESTAVA O PROBLEMA) -->
<c:if test="${not empty erro}">
    <div class="erro">
        ${erro}
    </div>
</c:if>

<form action="MotoristaServlet"
      method="post">

    <input type="hidden"
           name="action"
           value="atualizar">

    <input type="hidden"
           name="id"
           value="${motorista.id}">

    <label>NOME</label>
    <input type="text"
           name="nome"
           value="${motorista.nome}"
           required>

    <div class="grid-2">

        <div>
            <label>CPF</label>
            <input type="text"
                   name="cpf"
                   value="${motorista.cpf}"
                   required>
        </div>

        <div>
            <label>TELEFONE</label>
            <input type="text"
                   name="telefone"
                   value="${motorista.telefone}">
        </div>

    </div>

    <label>DATA NASCIMENTO</label>
    <input type="date"
           name="dataNascimento"
           value="${motorista.dataNascimento}">

    <div class="grid-3">

        <div>
            <label>CNH</label>
            <input type="text"
                   name="cnhNumero"
                   value="${motorista.cnhNumero}"
                   required>
        </div>

        <div>
            <label>CATEGORIA</label>
            <select name="cnhCategoria">

                <option value="${motorista.cnhCategoria}">
                    ${motorista.cnhCategoria}
                </option>

                <option value="A">A</option>
                <option value="B">B</option>
                <option value="C">C</option>
                <option value="D">D</option>
                <option value="E">E</option>

            </select>
        </div>

        <div>
            <label>VALIDADE</label>
            <input type="date"
                   name="cnhValidade"
                   value="${motorista.cnhValidade}">
        </div>

    </div>

    <div class="grid-2">

        <div>
            <label>VÍNCULO</label>
            <select name="tipoVinculo">

                <option value="${motorista.tipoVinculo}">
                    ${motorista.tipoVinculo}
                </option>

                <option value="Funcionário">Funcionário</option>
                <option value="Agregado">Agregado</option>
                <option value="Terceiro">Terceiro</option>

            </select>
        </div>

        <div>
            <label>STATUS</label>
            <select name="status">

                <option value="${motorista.status}">
                    ${motorista.status}
                </option>

                <option value="Ativo">Ativo</option>
                <option value="Inativo">Inativo</option>
                <option value="Suspenso">Suspenso</option>

            </select>
        </div>

    </div>

    <button type="submit">
        Atualizar Motorista
    </button>

</form>

</div>

</body>
</html>