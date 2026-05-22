<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>

<meta charset="UTF-8">

<title>Nova Ocorrência</title>

<style>

:root{

    --bg:#0a0a0f;
    --panel:#121218;
    --border:#1c1c24;
    --text:#e6e6e6;
    --input:#16161d;

    --primary:#3b82f6;
    --success:#22c55e;
    --danger:#ef4444;
}

*{
    box-sizing:border-box;
}

body{

    margin:0;

    background:var(--bg);

    color:var(--text);

    font-family:'Segoe UI',Arial,sans-serif;

    min-height:100vh;
}

.container{

    width:100%;

    max-width:1000px;

    margin:auto;

    padding:30px;
}

.card{

    background:var(--panel);

    border:1px solid var(--border);

    border-radius:12px;

    padding:30px;
}

h2{

    margin-top:0;

    margin-bottom:25px;
}

.voltar{

    display:inline-block;

    margin-bottom:20px;

    color:#3b82f6;

    text-decoration:none;

    font-weight:bold;
}

label{

    display:block;

    margin-bottom:6px;

    font-size:13px;

    color:#aaa;

    font-weight:600;
}

input,
select,
textarea{

    width:100%;

    padding:12px;

    border-radius:8px;

    border:1px solid var(--border);

    background:var(--input);

    color:#fff;

    margin-bottom:15px;

    box-sizing:border-box;
}

input:focus,
select:focus,
textarea:focus{

    outline:none;

    border-color:var(--primary);
}

textarea{

    resize:vertical;

    min-height:120px;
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

.btn{

    border:none;

    border-radius:8px;

    padding:14px;

    cursor:pointer;

    font-weight:bold;

    transition:0.2s;
}

.btn-salvar{

    background:var(--primary);

    color:white;

    width:100%;
}

.btn-salvar:hover{

    opacity:0.9;
}

.msg{

    padding:12px;

    border-radius:8px;

    margin-bottom:20px;
}

.msg-erro{

    background:rgba(239,68,68,0.12);

    border:1px solid var(--danger);

    color:var(--danger);
}

.info{

    margin-bottom:20px;

    padding:12px;

    border-radius:8px;

    background:#111827;

    border:1px solid #1f2937;

    color:#cbd5e1;
}

.hidden{
    display:none;
}

@media(max-width:800px){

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

<a href="OcorrenciaServlet?action=listar&freteId=${freteId}"
   class="voltar">

   ← Voltar para Ocorrências

</a>

<h2>

    📍 Nova Ocorrência

</h2>

<div class="info">

    Frete ID:
    <strong>${freteId}</strong>

</div>

<c:if test="${not empty erro}">

    <div class="msg msg-erro">

        ${erro}

    </div>

</c:if>

<form action="OcorrenciaServlet"
      method="post"
      onsubmit="return validarFormulario()">

<input type="hidden"
       name="action"
       value="salvar">

<input type="hidden"
       name="freteId"
       value="${freteId}">

<!-- TIPO -->

<label>TIPO DA OCORRÊNCIA</label>

<select name="tipoOcorrencia"
        id="tipoOcorrencia"
        onchange="validarCampos()"
        required>

    <option value="">
        Selecione
    </option>

    <option value="Saída do Pátio">
        Saída do Pátio
    </option>

    <option value="Em Rota">
        Em Rota
    </option>

    <option value="Tentativa de Entrega">
        Tentativa de Entrega
    </option>

    <option value="Entrega Realizada">
        Entrega Realizada
    </option>

    <option value="Avaria">
        Avaria
    </option>

    <option value="Extravio">
        Extravio
    </option>

    <option value="Outros">
        Outros
    </option>

</select>

<!-- DATA -->

<div class="grid-2">

    <div>

        <label>DATA/HORA</label>

        <input type="datetime-local"
               name="dataHora"
               required>

    </div>

    <div>

        <label>UF</label>

        <select name="uf"
                required>

            <option value="">Selecione</option>

            <option value="AC">AC</option>
            <option value="AL">AL</option>
            <option value="AP">AP</option>
            <option value="AM">AM</option>
            <option value="BA">BA</option>
            <option value="CE">CE</option>
            <option value="DF">DF</option>
            <option value="ES">ES</option>
            <option value="GO">GO</option>
            <option value="MA">MA</option>
            <option value="MT">MT</option>
            <option value="MS">MS</option>
            <option value="MG">MG</option>
            <option value="PA">PA</option>
            <option value="PB">PB</option>
            <option value="PR">PR</option>
            <option value="PE">PE</option>
            <option value="PI">PI</option>
            <option value="RJ">RJ</option>
            <option value="RN">RN</option>
            <option value="RS">RS</option>
            <option value="RO">RO</option>
            <option value="RR">RR</option>
            <option value="SC">SC</option>
            <option value="SP">SP</option>
            <option value="SE">SE</option>
            <option value="TO">TO</option>

        </select>

    </div>

</div>

<label>MUNICÍPIO</label>

<input type="text"
       name="municipio"
       required>

<!-- DESCRICAO -->

<div id="blocoDescricao"
     class="hidden">

    <label>DESCRIÇÃO</label>

    <textarea name="descricao"
              id="descricao"></textarea>

</div>

<!-- RECEBEDOR -->

<div id="blocoRecebedor"
     class="hidden">

<div class="grid-2">

    <div>

        <label>NOME RECEBEDOR</label>

        <input type="text"
               name="nomeRecebedor"
               id="nomeRecebedor">

    </div>

    <div>

        <label>DOCUMENTO RECEBEDOR</label>

        <input type="text"
               name="documentoRecebedor"
               id="documentoRecebedor">

    </div>

</div>

</div>

<button type="submit"
        class="btn btn-salvar">

    Salvar Ocorrência

</button>

</form>

</div>

</div>

<script>

function validarCampos(){

    let tipo =
        document.getElementById(
            "tipoOcorrencia"
        ).value;

    let blocoDescricao =
        document.getElementById(
            "blocoDescricao"
        );

    let blocoRecebedor =
        document.getElementById(
            "blocoRecebedor"
        );

    blocoDescricao.classList.add("hidden");
    blocoRecebedor.classList.add("hidden");

    /*
     * DESCRIÇÃO
     */
    if(
        tipo === "Avaria" ||
        tipo === "Extravio" ||
        tipo === "Outros"
    ){

        blocoDescricao.classList.remove(
            "hidden"
        );
    }

    /*
     * RECEBEDOR
     */
    if(tipo === "Entrega Realizada"){

        blocoRecebedor.classList.remove(
            "hidden"
        );
    }
}

function validarFormulario(){

    let tipo =
        document.getElementById(
            "tipoOcorrencia"
        ).value;

    /*
     * DESCRIÇÃO
     */
    if(
        tipo === "Avaria" ||
        tipo === "Extravio" ||
        tipo === "Outros"
    ){

        let descricao =
            document.getElementById(
                "descricao"
            ).value;

        if(descricao.trim() === ""){

            alert(
                "Descrição obrigatória."
            );

            return false;
        }
    }

    /*
     * RECEBEDOR
     */
    if(tipo === "Entrega Realizada"){

        let nome =
            document.getElementById(
                "nomeRecebedor"
            ).value;

        let documento =
            document.getElementById(
                "documentoRecebedor"
            ).value;

        if(nome.trim() === ""){

            alert(
                "Informe o nome do recebedor."
            );

            return false;
        }

        if(documento.trim() === ""){

            alert(
                "Informe o documento do recebedor."
            );

            return false;
        }
    }

    return true;
}

</script>

</body>
</html>