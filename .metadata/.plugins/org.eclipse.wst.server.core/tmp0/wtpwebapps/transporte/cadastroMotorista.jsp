<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>

<meta charset="UTF-8">

<title>Sistema Logística | Novo Motorista</title>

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

body{
    background: var(--bg);
    font-family: 'Segoe UI', Arial, sans-serif;
    color: var(--text);
    margin:0;
    display:flex;
    justify-content:center;
    align-items:center;
    min-height:100vh;
}

.container{
    width:100%;
    max-width:900px;
    padding:20px;
}

.card{
    background:var(--panel);
    padding:30px;
    border-radius:12px;
    border:1px solid var(--border);
    box-shadow:0 10px 25px rgba(0,0,0,0.5);
}

h2{
    margin-top:0;
    font-size:1.5rem;
    border-bottom:1px solid var(--border);
    padding-bottom:10px;
    margin-bottom:20px;
}

label{
    display:block;
    margin-bottom:6px;
    font-size:13px;
    color:#aaa;
    font-weight:600;
}

input, select{
    width:100%;
    padding:12px;
    margin-bottom:15px;
    border-radius:8px;
    border:1px solid var(--border);
    background:#16161d;
    color:var(--input-text);
    font-size:14px;
    box-sizing:border-box;
}

input:focus,
select:focus{
    border-color:var(--primary);
    outline:none;
    background:#1c1c26;
    color:#fff;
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

.btn-salvar{
    width:100%;
    padding:12px;
    background:var(--primary);
    border:none;
    color:white;
    border-radius:8px;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
    margin-top:10px;
}

.btn-salvar:hover{
    filter:brightness(1.1);
}

.btn-voltar{
    display:inline-flex;
    align-items:center;
    margin-bottom:15px;
    color:var(--primary);
    text-decoration:none;
    font-size:14px;
}

.msg{
    padding:10px;
    border-radius:6px;
    margin-bottom:20px;
    text-align:center;
}

.error-msg{
    background:rgba(239,68,68,0.1);
    border:1px solid var(--error);
    color:var(--error);
}

.success-msg{
    background:rgba(34,197,94,0.1);
    border:1px solid var(--success);
    color:var(--success);
}

@media(max-width:700px){

    .grid-2,
    .grid-3{

        grid-template-columns:1fr;
    }
}

</style>

</head>

<body>

<div class="container">

<div class="card">

<a href="MotoristaServlet?action=listar"
   class="btn-voltar">

   ⬅ Voltar para Listagem

</a>

<h2>Novo Cadastro de Motorista</h2>

<c:if test="${not empty erro}">
    <div class="msg error-msg">
        ${erro}
    </div>
</c:if>

<c:if test="${param.sucesso == '1'}">
    <div class="msg success-msg">
        Motorista cadastrado com sucesso!
    </div>
</c:if>

<form action="MotoristaServlet"
      method="post"
      onsubmit="return validarForm()">

<input type="hidden"
       name="action"
       value="salvar">

<!-- NOME -->
<label for="nome">NOME</label>

<input type="text"
       id="nome"
       name="nome"
       required>

<!-- CPF / TELEFONE -->
<div class="grid-2">

    <div>

        <label for="cpf">CPF</label>

        <input type="text"
               id="cpf"
               name="cpf"
               maxlength="14"
               placeholder="000.000.000-00"
               required>

    </div>

    <div>

        <label for="telefone">TELEFONE</label>

        <input type="text"
               id="telefone"
               name="telefone"
               placeholder="(81)99999-9999">

    </div>

</div>

<!-- NASCIMENTO -->
<label for="dataNascimento">
    DATA NASCIMENTO
</label>

<input type="date"
       id="dataNascimento"
       name="dataNascimento">

<!-- CNH -->
<div class="grid-3">

    <div>

        <label for="cnhNumero">
            CNH NÚMERO
        </label>

        <input type="text"
               id="cnhNumero"
               name="cnhNumero"
               required>

    </div>

    <div>

        <label for="cnhCategoria">
            CATEGORIA
        </label>

        <select id="cnhCategoria"
                name="cnhCategoria"
                required>

            <option value="">Selecione...</option>
            <option value="A">A</option>
            <option value="B">B</option>
            <option value="C">C</option>
            <option value="D">D</option>
            <option value="E">E</option>
            <option value="AB">AB</option>
            <option value="AC">AC</option>
            <option value="AD">AD</option>
            <option value="AE">AE</option>

        </select>

    </div>

    <div>

        <label for="cnhValidade">
            VALIDADE CNH
        </label>

        <input type="date"
               id="cnhValidade"
               name="cnhValidade"
               required>

    </div>

</div>

<!-- VINCULO / STATUS -->
<div class="grid-2">

    <div>

        <label for="tipoVinculo">
            VÍNCULO
        </label>

        <select id="tipoVinculo"
                name="tipoVinculo">

            <option value="Funcionário">
                Funcionário
            </option>

            <option value="Agregado">
                Agregado
            </option>

            <option value="Terceiro">
                Terceiro
            </option>

        </select>

    </div>

    <div>

        <label for="status">
            STATUS
        </label>

        <select id="status"
                name="status">

            <option value="Ativo">
                Ativo
            </option>

            <option value="Inativo">
                Inativo
            </option>

            <option value="Suspenso">
                Suspenso
            </option>

        </select>

    </div>

</div>

<button type="submit"
        class="btn-salvar">

    Finalizar Cadastro

</button>

</form>

</div>
</div>

<script>

function validarForm(){

    const cpf =
        document.getElementById("cpf")
        .value
        .replace(/\D/g,'');

    if(cpf.length != 11){

        alert("CPF inválido.");
        return false;
    }

    return true;
}

</script>

</body>
</html>