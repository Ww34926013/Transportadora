<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>

<meta charset="UTF-8">

<title>Editar Cliente</title>

<style>

:root{
    --bg:#0a0a0f;
    --panel:#121218;
    --border:#1c1c24;
    --text:#e6e6e6;
    --primary:#3b82f6;
    --input:#16161d;
}

body{
    background:var(--bg);
    color:var(--text);
    font-family:'Segoe UI',sans-serif;
    margin:0;
    padding:20px;
}

.container{
    width:100%;
    max-width:1100px;
    margin:auto;
}

.card{
    background:var(--panel);
    padding:30px;
    border-radius:14px;
    border:1px solid var(--border);
    box-shadow:0 0 25px rgba(0,0,0,.35);
}

h2{
    margin-top:0;
    margin-bottom:25px;
}

h3{
    margin-top:25px;
    margin-bottom:15px;
    color:#fff;
    border-bottom:1px solid var(--border);
    padding-bottom:8px;
}

label{
    display:block;
    margin-bottom:6px;
    color:#aaa;
    font-size:13px;
    font-weight:600;
}

input,
select,
textarea{
    width:100%;
    padding:12px;
    border-radius:10px;
    border:1px solid var(--border);
    background:var(--input);
    color:#fff;
    box-sizing:border-box;
    margin-bottom:15px;
    transition:.2s;
}

input:focus,
select:focus,
textarea:focus{
    border-color:var(--primary);
    outline:none;
}

textarea{
    resize:none;
    height:90px;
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

.flags{
    display:flex;
    gap:25px;
    flex-wrap:wrap;
    margin-top:10px;
    margin-bottom:20px;
}

.flags label{
    display:flex;
    align-items:center;
    gap:8px;
    color:#ddd;
    margin:0;
}

.flags input{
    width:auto;
    margin:0;
}

.btn{
    width:100%;
    padding:14px;
    border:none;
    border-radius:10px;
    background:var(--primary);
    color:white;
    font-weight:bold;
    cursor:pointer;
    font-size:15px;
    margin-top:10px;
}

.btn:hover{
    filter:brightness(1.1);
}

.voltar{
    display:inline-block;
    margin-bottom:20px;
    color:var(--primary);
    text-decoration:none;
    font-weight:bold;
}

.erro{
    background:#3b1111;
    border:1px solid #7f1d1d;
    color:#fca5a5;
    padding:12px;
    border-radius:10px;
    margin-bottom:20px;
}

#cepLoading{
    display:none;
    color:#60a5fa;
    font-size:12px;
    margin-top:-10px;
    margin-bottom:10px;
}

.numero-box{
    max-width:140px;
}

@media(max-width:900px){

    .grid-2,
    .grid-3{
        grid-template-columns:1fr;
    }

    .numero-box{
        max-width:100%;
    }
}

</style>

</head>

<body>

<div class="container">

<div class="card">

<a href="ClienteServlet?action=listar"
   class="voltar">

   ⬅ Voltar

</a>

<h2>Editar Cliente</h2>

<c:if test="${not empty erro}">
    <div class="erro">
        ${erro}
    </div>
</c:if>

<form action="ClienteServlet"
      method="post">

<input type="hidden"
       name="action"
       value="atualizar">

<input type="hidden"
       name="id"
       value="${cliente.id}">

<!-- DADOS -->
<h3>Dados do Cliente</h3>

<div>

    <label>Razão Social *</label>

    <input type="text"
           name="razaoSocial"
           value="${cliente.razaoSocial}"
           required>

</div>

<div>

    <label>Nome Fantasia</label>

    <input type="text"
           name="nomeFantasia"
           value="${cliente.nomeFantasia}">

</div>

<div class="grid-2">

    <div>

        <label>Tipo Pessoa *</label>

        <select name="tipoPessoa"
                id="tipoPessoa"
                onchange="ajustarTipoPessoa()"
                required>

            <option value="PF"
                <c:if test="${cliente.tipoPessoa == 'PF'}">selected</c:if>>
                Pessoa Física
            </option>

            <option value="PJ"
                <c:if test="${cliente.tipoPessoa == 'PJ'}">selected</c:if>>
                Pessoa Jurídica
            </option>

        </select>

    </div>

    <div>

        <label id="labelDocumento">
            CPF / CNPJ *
        </label>

        <input type="text"
               name="documento"
               id="documento"
               value="${cliente.documento}"
               oninput="mascaraDocumento(this)"
               required>

    </div>

</div>

<div class="grid-2">

    <div>

        <label>Tipo Cliente *</label>

        <select name="tipoCliente"
                required>

            <option value="REMETENTE"
                <c:if test="${cliente.tipoCliente == 'REMETENTE'}">selected</c:if>>
                Remetente
            </option>

            <option value="DESTINATARIO"
                <c:if test="${cliente.tipoCliente == 'DESTINATARIO'}">selected</c:if>>
                Destinatário
            </option>

            <option value="AMBOS"
                <c:if test="${cliente.tipoCliente == 'AMBOS'}">selected</c:if>>
                Ambos
            </option>

        </select>

    </div>

    <div>

        <label>Status *</label>

        <select name="status">

            <option value="Ativo"
                <c:if test="${cliente.status == 'Ativo'}">selected</c:if>>
                Ativo
            </option>

            <option value="Inativo"
                <c:if test="${cliente.status == 'Inativo'}">selected</c:if>>
                Inativo
            </option>

            <option value="Bloqueado"
                <c:if test="${cliente.status == 'Bloqueado'}">selected</c:if>>
                Bloqueado
            </option>

        </select>

    </div>

</div>

<label>Data Nascimento / Fundação</label>

<input type="date"
       name="dataNascimentoFundacao"
       value="${cliente.dataNascimentoFundacao}">

<div class="grid-2">

    <div>

        <label>Inscrição Estadual</label>

        <input type="text"
               name="inscricaoEstadual"
               value="${cliente.inscricaoEstadual}">

    </div>

    <div>

        <label>Inscrição Municipal</label>

        <input type="text"
               name="inscricaoMunicipal"
               value="${cliente.inscricaoMunicipal}">

    </div>

</div>

<!-- FLAGS -->
<div class="flags">

    <label>
        <input type="checkbox"
               name="issRetidoFonte"
               <c:if test="${cliente.issRetidoFonte}">checked</c:if>>
        ISS Retido
    </label>

    <label>
        <input type="checkbox"
               name="consumidorFinal"
               <c:if test="${cliente.consumidorFinal}">checked</c:if>>
        Consumidor Final
    </label>

    <label>
        <input type="checkbox"
               name="produtorRural"
               <c:if test="${cliente.produtorRural}">checked</c:if>>
        Produtor Rural
    </label>

</div>

<!-- ENDEREÇO -->
<h3>Endereço</h3>

<div class="grid-3">

    <div>

        <label>CEP</label>

        <input type="text"
               name="cep"
               id="cep"
               value="${cliente.cep}"
               oninput="mascaraCep(this)"
               onblur="buscarCepAuto(this)">

        <div id="cepLoading">
            🔄 Buscando endereço...
        </div>

    </div>

    <div>

        <label>UF</label>

        <select name="uf"
                id="uf">

            <option value="">Selecione</option>

            <option value="AC" <c:if test="${cliente.uf == 'AC'}">selected</c:if>>AC</option>
            <option value="AL" <c:if test="${cliente.uf == 'AL'}">selected</c:if>>AL</option>
            <option value="AP" <c:if test="${cliente.uf == 'AP'}">selected</c:if>>AP</option>
            <option value="AM" <c:if test="${cliente.uf == 'AM'}">selected</c:if>>AM</option>
            <option value="BA" <c:if test="${cliente.uf == 'BA'}">selected</c:if>>BA</option>
            <option value="CE" <c:if test="${cliente.uf == 'CE'}">selected</c:if>>CE</option>
            <option value="DF" <c:if test="${cliente.uf == 'DF'}">selected</c:if>>DF</option>
            <option value="ES" <c:if test="${cliente.uf == 'ES'}">selected</c:if>>ES</option>
            <option value="GO" <c:if test="${cliente.uf == 'GO'}">selected</c:if>>GO</option>
            <option value="MA" <c:if test="${cliente.uf == 'MA'}">selected</c:if>>MA</option>
            <option value="MG" <c:if test="${cliente.uf == 'MG'}">selected</c:if>>MG</option>
            <option value="PB" <c:if test="${cliente.uf == 'PB'}">selected</c:if>>PB</option>
            <option value="PE" <c:if test="${cliente.uf == 'PE'}">selected</c:if>>PE</option>
            <option value="PI" <c:if test="${cliente.uf == 'PI'}">selected</c:if>>PI</option>
            <option value="PR" <c:if test="${cliente.uf == 'PR'}">selected</c:if>>PR</option>
            <option value="RJ" <c:if test="${cliente.uf == 'RJ'}">selected</c:if>>RJ</option>
            <option value="RN" <c:if test="${cliente.uf == 'RN'}">selected</c:if>>RN</option>
            <option value="RS" <c:if test="${cliente.uf == 'RS'}">selected</c:if>>RS</option>
            <option value="SC" <c:if test="${cliente.uf == 'SC'}">selected</c:if>>SC</option>
            <option value="SE" <c:if test="${cliente.uf == 'SE'}">selected</c:if>>SE</option>
            <option value="SP" <c:if test="${cliente.uf == 'SP'}">selected</c:if>>SP</option>
            <option value="TO" <c:if test="${cliente.uf == 'TO'}">selected</c:if>>TO</option>

        </select>

    </div>

    <div>

        <label>Município</label>

        <input type="text"
               name="municipio"
               id="municipio"
               value="${cliente.municipio}">

    </div>

</div>

<div>

    <label>Bairro</label>

    <input type="text"
           name="bairro"
           id="bairro"
           value="${cliente.bairro}">

</div>

<div class="grid-2">

    <div>

        <label>Logradouro</label>

        <input type="text"
               name="logradouro"
               id="logradouro"
               value="${cliente.logradouro}">

    </div>

    <div class="numero-box">

        <label>Número</label>

        <input type="text"
               name="numero"
               value="${cliente.numero}">

    </div>

</div>

<div>

    <label>Complemento</label>

    <input type="text"
           name="complemento"
           value="${cliente.complemento}">

</div>

<!-- CONTATO -->
<h3>Contato</h3>

<div class="grid-2">

    <div>

        <label>Telefone</label>

        <input type="text"
               id="telefone"
               name="telefone"
               value="${cliente.telefone}"
               oninput="mascaraTelefone(this)">

    </div>

    <div>

        <label>Email</label>

        <input type="email"
               name="email"
               value="${cliente.email}">

    </div>

</div>

<label>Observação</label>

<textarea name="observacao">${cliente.observacao}</textarea>

<button type="submit"
        class="btn">

    Atualizar Cliente

</button>

</form>

</div>
</div>

<script>

function mascaraDocumento(input){

    let tipo =
        document.getElementById("tipoPessoa").value;

    let v =
        input.value.replace(/\D/g,'');

    if(tipo === "PF"){

        v = v.replace(/(\d{3})(\d)/,"$1.$2");
        v = v.replace(/(\d{3})(\d)/,"$1.$2");
        v = v.replace(/(\d{3})(\d{1,2})$/,"$1-$2");

    }else{

        v = v.replace(/^(\d{2})(\d)/,"$1.$2");
        v = v.replace(/^(\d{2})\.(\d{3})(\d)/,"$1.$2.$3");
        v = v.replace(/\.(\d{3})(\d)/,".$1/$2");
        v = v.replace(/(\d{4})(\d)/,"$1-$2");
    }

    input.value = v;
}

function mascaraCep(input){

    let v =
        input.value.replace(/\D/g,'');

    v = v.replace(/^(\d{5})(\d)/,"$1-$2");

    input.value = v;
}

function mascaraTelefone(input){

    let v =
        input.value.replace(/\D/g,'');

    v = v.replace(/(\d{2})(\d)/,"($1) $2");
    v = v.replace(/(\d{5})(\d)/,"$1-$2");

    input.value = v;
}

function buscarCepAuto(input){

    let cep =
        input.value.replace(/\D/g,'');

    if(cep.length !== 8){
        return;
    }

    document.getElementById("cepLoading")
        .style.display = "block";

    fetch("https://viacep.com.br/ws/" + cep + "/json/")

    .then(r => r.json())

    .then(data => {

        document.getElementById("cepLoading")
            .style.display = "none";

        if(data.erro){
            return;
        }

        document.getElementById("logradouro").value =
            data.logradouro || "";

        document.getElementById("bairro").value =
            data.bairro || "";

        document.getElementById("uf").value =
            data.uf || "";

        document.getElementById("municipio").value =
            data.localidade || "";

    })

    .catch(() => {

        document.getElementById("cepLoading")
            .style.display = "none";

    });

}

</script>

</body>
</html>