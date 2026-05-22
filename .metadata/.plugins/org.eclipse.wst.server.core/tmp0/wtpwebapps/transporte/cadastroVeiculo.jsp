<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>
<meta charset="UTF-8">

<title>Sistema Logística | Novo Veículo</title>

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

.success-msg {
    background: rgba(34, 197, 94, 0.1);
    color: var(--success);
    border: 1px solid var(--success);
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

    <h2>Novo Cadastro de Veículo</h2>

    <!-- ERRO -->
    <c:if test="${not empty erro}">

        <div class="msg error-msg">

            ${erro}

        </div>

    </c:if>

    <!-- SUCESSO -->
    <c:if test="${param.sucesso == '1'}">

        <div class="msg success-msg">

            Veículo cadastrado com sucesso!

        </div>

    </c:if>

    <form action="VeiculoServlet"
          method="post"
          onsubmit="return validarForm()">

        <!-- ACTION -->
        <input type="hidden"
               name="action"
               value="salvar">

        <!-- PLACA -->
        <label for="placa">PLACA</label>

        <input type="text"
               id="placa"
               name="placa"
               placeholder="ABC1234"
               maxlength="7"
               style="text-transform:uppercase"
               required>

        <!-- TIPO / STATUS -->
        <div class="grid-2">

            <div>

                <label for="tipo">TIPO</label>

                <select id="tipo"
                        name="tipo"
                        required>

                    <option value="">
                        Selecione...
                    </option>

                    <option value="Truck">
                        Truck
                    </option>

                    <option value="Carreta">
                        Carreta
                    </option>

                    <option value="Van">
                        Van
                    </option>

                    <option value="Utilitário">
                        Utilitário
                    </option>

                </select>

            </div>

            <div>

                <label for="status">STATUS</label>

                <select id="status"
                        name="status"
                        required>

                    <option value="Disponível">
                        Disponível
                    </option>

                    <option value="Em Viagem">
                        Em Viagem
                    </option>

                    <option value="Manutenção">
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
                       placeholder="Registro ANTT">

            </div>

            <div>

                <label for="anoFabricacao">

                    ANO FABRICAÇÃO

                </label>

                <input type="number"
                       id="anoFabricacao"
                       name="anoFabricacao"
                       placeholder="2022">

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
                       placeholder="0.00">

            </div>

            <div>

                <label for="capacidadeKg">

                    CAPACIDADE KG

                </label>

                <input type="number"
                       step="0.01"
                       id="capacidadeKg"
                       name="capacidadeKg"
                       placeholder="0.00">

            </div>

            <div>

                <label for="volumeM3">

                    VOLUME M³

                </label>

                <input type="number"
                       step="0.01"
                       id="volumeM3"
                       name="volumeM3"
                       placeholder="0.00">

            </div>

        </div>

        <!-- BOTÃO -->
        <button type="submit"
                class="btn-salvar">

            Finalizar Cadastro

        </button>

    </form>

</div>
</div>

<script>

function validarForm(){

    // CAMPOS
    const placa =
        document.getElementById("placa").value.trim();

    const tipo =
        document.getElementById("tipo").value;

    const status =
        document.getElementById("status").value;

    const rntrc =
        document.getElementById("rntrc").value.trim();

    const ano =
        document.getElementById("anoFabricacao").value.trim();

    const tara =
        document.getElementById("taraKg").value.trim();

    const capacidade =
        document.getElementById("capacidadeKg").value.trim();

    const volume =
        document.getElementById("volumeM3").value.trim();

    // PLACA
    if(placa.length !== 7){

        alert(
            "A placa deve possuir exatamente 7 caracteres."
        );

        return false;
    }

    // FORMATO PLACA
    const regexPlaca =
        /^[A-Za-z]{3}[0-9][A-Z0-9][0-9]{2}$/;

    if(!regexPlaca.test(placa)){

        alert(
            "Formato da placa inválido. Ex: ABC1234 ou ABC1D23"
        );

        return false;
    }

    // TIPO
    if(tipo === ""){

        alert(
            "Selecione o tipo do veículo."
        );

        return false;
    }

    // STATUS
    if(status === ""){

        alert(
            "Selecione o status do veículo."
        );

        return false;
    }

    // RNTRC
    if(rntrc !== ""){

        if(rntrc.length < 5){

            alert(
                "RNTRC inválido."
            );

            return false;
        }
    }

    // ANO
    if(ano !== ""){

        const anoAtual =
            new Date().getFullYear();

        if(ano < 1950 ||
           ano > (anoAtual + 1)){

            alert(
                "Ano de fabricação inválido."
            );

            return false;
        }
    }

    // TARA
    if(tara !== ""){

        if(parseFloat(tara) < 0){

            alert(
                "Tara não pode ser negativa."
            );

            return false;
        }
    }

    // CAPACIDADE
    if(capacidade !== ""){

        if(parseFloat(capacidade) < 0){

            alert(
                "Capacidade não pode ser negativa."
            );

            return false;
        }
    }

    // VOLUME
    if(volume !== ""){

        if(parseFloat(volume) < 0){

            alert(
                "Volume não pode ser negativo."
            );

            return false;
        }
    }

    // CAPACIDADE X TARA
    if(tara !== "" &&
       capacidade !== ""){

        if(parseFloat(capacidade) <
           parseFloat(tara)){

            const confirmar =
                confirm(
                    "A capacidade está menor que a tara. Deseja continuar?"
                );

            if(!confirmar){

                return false;
            }
        }
    }

    return true;
}
document.getElementById("placa")
.addEventListener("input", function() {

    this.value =
        this.value.toUpperCase();

});

</script>

</body>
</html>