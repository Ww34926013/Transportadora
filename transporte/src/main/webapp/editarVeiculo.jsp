<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>
<meta charset="UTF-8">

<title>Sistema Logística | Editar Veículo</title>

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

.container {
    width: 100%;
    max-width: 750px;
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

input,
select {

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

input:focus,
select:focus {

    border-color: var(--primary);
    color: #ffffff;
    outline: none;
    background: #1c1c26;
}

.grid-2 {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 15px;
}

.grid-3 {
    display: grid;
    grid-template-columns: 1fr 1fr 1fr;
    gap: 15px;
}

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
}

.msg {
    padding: 10px;
    border-radius: 6px;
    margin-bottom: 20px;
    text-align: center;
    font-size: 14px;
}

.error-msg {
    background: rgba(239, 68, 68, 0.1);
    color: var(--error);
    border: 1px solid var(--error);
}

@media (max-width: 700px) {

    .grid-2,
    .grid-3 {

        grid-template-columns: 1fr;
    }
}

</style>

</head>

<body>

<div class="container">

<div class="card">

    <!-- VOLTAR -->
    <a href="VeiculoServlet?action=listar"
       class="btn-voltar">

        <span style="margin-right:8px;">⬅</span>
        Voltar para Listagem

    </a>

    <h2>Editar Veículo</h2>

    <!-- ERRO -->
    <c:if test="${not empty erro}">

        <div class="msg error-msg">

            ${erro}

        </div>

    </c:if>

    <!-- VERIFICA VEÍCULO -->
    <c:if test="${not empty veiculo}">

    <form action="VeiculoServlet"
          method="post"
          onsubmit="return validarForm()">

        <!-- CONTROLE -->
        <input type="hidden"
               name="action"
               value="atualizar">

        <input type="hidden"
               name="id"
               value="${veiculo.id}">

        <!-- PLACA -->
        <label for="placa">PLACA</label>

        <input type="text"
               id="placa"
               name="placa"
               value="${veiculo.placa}"
               maxlength="7"
               required>

        <!-- TIPO / STATUS -->
        <div class="grid-2">

            <div>

                <label for="tipo">TIPO</label>

                <select id="tipo"
                        name="tipo"
                        required>

                    <option value="Truck"
                        ${veiculo.tipo == 'Truck' ? 'selected' : ''}>

                        Truck

                    </option>

                    <option value="Carreta"
                        ${veiculo.tipo == 'Carreta' ? 'selected' : ''}>

                        Carreta

                    </option>

                    <option value="Van"
                        ${veiculo.tipo == 'Van' ? 'selected' : ''}>

                        Van

                    </option>

                    <option value="Utilitário"
                        ${veiculo.tipo == 'Utilitário' ? 'selected' : ''}>

                        Utilitário

                    </option>

                </select>

            </div>

            <div>

                <label for="status">STATUS</label>

                <select id="status"
                        name="status"
                        required>

                    <option value="Disponível"
                        ${veiculo.status == 'Disponível' ? 'selected' : ''}>

                        Disponível

                    </option>

                    <option value="Em Viagem"
                        ${veiculo.status == 'Em Viagem' ? 'selected' : ''}>

                        Em Viagem

                    </option>

                    <option value="Manutenção"
                        ${veiculo.status == 'Manutenção' ? 'selected' : ''}>

                        Manutenção

                    </option>

                </select>

            </div>

        </div>

        <!-- RNTRC / ANO -->
        <div class="grid-2">

            <div>

                <label for="rntrc">RNTRC</label>

                <input type="text"
                       id="rntrc"
                       name="rntrc"
                       value="${veiculo.rntrc}">

            </div>

            <div>

                <label for="anoFabricacao">

                    ANO FABRICAÇÃO

                </label>

                <input type="number"
                       id="anoFabricacao"
                       name="anoFabricacao"
                       value="${veiculo.anoFabricacao}">

            </div>

        </div>

        <!-- PESOS -->
        <div class="grid-3">

            <div>

                <label for="taraKg">
                    TARA KG
                </label>

                <input type="number"
                       step="0.01"
                       id="taraKg"
                       name="taraKg"
                       value="${veiculo.taraKg}">

            </div>

            <div>

                <label for="capacidadeKg">
                    CAPACIDADE KG
                </label>

                <input type="number"
                       step="0.01"
                       id="capacidadeKg"
                       name="capacidadeKg"
                       value="${veiculo.capacidadeKg}">

            </div>

            <div>

                <label for="volumeM3">
                    VOLUME M³
                </label>

                <input type="number"
                       step="0.01"
                       id="volumeM3"
                       name="volumeM3"
                       value="${veiculo.volumeM3}">

            </div>

        </div>

        <!-- BOTÃO -->
        <button type="submit"
                class="btn-salvar">

            Atualizar Veículo

        </button>

    </form>

    </c:if>

    <!-- VEÍCULO NÃO ENCONTRADO -->
    <c:if test="${empty veiculo}">

        <div class="msg error-msg">

            Veículo não encontrado.

        </div>

    </c:if>

</div>
</div>

<script>

function validarForm(){

    const placa =
        document.getElementById("placa").value;

    if(placa.length < 7){

        alert("A placa deve possuir 7 caracteres.");
        return false;
    }

    return true;
}

</script>

</body>
</html>