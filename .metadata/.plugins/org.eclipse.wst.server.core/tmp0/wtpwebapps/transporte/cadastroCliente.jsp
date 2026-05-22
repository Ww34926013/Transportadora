<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>

<meta charset="UTF-8">

<title>Novo Cliente</title>

<style>

:root{
    --bg:#0a0a0f;
    --panel:#121218;
    --text:#e6e6e6;
    --input:#16161d;
    --border:#1c1c24;
    --primary:#3b82f6;
    --primary-hover:#2563eb;
    --danger:#ef4444;
}

*{
    box-sizing:border-box;
}

body{
    background:var(--bg);
    color:var(--text);
    font-family:'Segoe UI',sans-serif;
    margin:0;
    padding:25px;
}

.container{
    width:100%;
    max-width:1000px;
    margin:auto;
}

.card{
    background:var(--panel);
    border:1px solid var(--border);
    border-radius:14px;
    padding:30px;
    box-shadow:0 10px 30px rgba(0,0,0,.35);
}

.topo{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:25px;
}

h2{
    margin:0;
    font-size:28px;
}

h3{
    margin-top:35px;
    margin-bottom:20px;
    color:#fff;
    font-size:18px;
    border-bottom:1px solid var(--border);
    padding-bottom:10px;
}

.voltar{
    color:var(--primary);
    text-decoration:none;
    font-size:14px;
    font-weight:600;
}

.voltar:hover{
    text-decoration:underline;
}

label{
    display:block;
    margin-bottom:7px;
    font-size:12px;
    color:#9ca3af;
    font-weight:600;
    letter-spacing:.5px;
}

input,
select,
textarea{
    width:100%;
    padding:13px 14px;
    border-radius:10px;
    border:1px solid var(--border);
    background:var(--input);
    color:white;
    font-size:14px;
    margin-bottom:18px;
    transition:.2s;
}

input:focus,
select:focus,
textarea:focus{
    border-color:var(--primary);
    outline:none;
    box-shadow:0 0 0 3px rgba(59,130,246,.15);
}

textarea{
    min-height:100px;
    resize:vertical;
}

.row{
    display:flex;
    gap:15px;
}

.flags{
    display:flex;
    gap:25px;
    flex-wrap:wrap;
    margin-bottom:20px;
}

.flags label{
    display:flex;
    align-items:center;
    gap:8px;
    color:#ddd;
    font-size:14px;
    cursor:pointer;
}

.flags input{
    width:auto;
    margin:0;
}

.btn{
    width:100%;
    border:none;
    background:var(--primary);
    color:white;
    padding:15px;
    border-radius:10px;
    font-size:15px;
    font-weight:bold;
    cursor:pointer;
    transition:.2s;
    margin-top:10px;
}

.btn:hover{
    background:var(--primary-hover);
    transform:translateY(-1px);
}

.erro{
    background:rgba(239,68,68,.12);
    border:1px solid rgba(239,68,68,.35);
    color:#fca5a5;
    padding:14px;
    border-radius:10px;
    margin-bottom:20px;
}

@media(max-width:768px){

    .row{
        flex-direction:column;
    }

    body{
        padding:15px;
    }

    .card{
        padding:20px;
    }
}

</style>

</head>

<body>

<div class="container">

<div class="card">

<div class="topo">

    <h2>Novo Cliente</h2>

    <a class="voltar"
       href="ClienteServlet?action=listar">

       ⬅ Voltar

    </a>

</div>

<c:if test="${not empty erro}">
    <div class="erro">
        ${erro}
    </div>
</c:if>

<form action="ClienteServlet"
      method="post">

<input type="hidden"
       name="action"
       value="salvar">

<!-- ================= DADOS ================= -->

<h3>Dados do Cliente</h3>

<div>

    <label>RAZÃO SOCIAL *</label>

    <input name="razaoSocial"
           required>

</div>

<div>

    <label>NOME FANTASIA</label>

    <input name="nomeFantasia">

</div>

<div class="row">

    <div style="width:220px;">

        <label>TIPO PESSOA *</label>

        <select name="tipoPessoa"
                id="tipoPessoa"
                onchange="mascaraDoc()"
                required>

            <option value="PF">Pessoa Física</option>
            <option value="PJ">Pessoa Jurídica</option>

        </select>

    </div>

    <div style="flex:1;">

        <label>CPF / CNPJ *</label>

        <input name="documento"
               id="documento"
               oninput="mascaraDoc()"
               required>

    </div>

</div>

<div class="row">

    <div style="width:260px;">

        <label>TIPO CLIENTE *</label>

        <select name="tipoCliente" required>

            <option value="REMETENTE">Remetente</option>
            <option value="DESTINATARIO">Destinatário</option>
            <option value="AMBOS">Ambos</option>

        </select>

    </div>

    <div style="width:220px;">

        <label>STATUS *</label>

        <select name="status" required>

            <option value="ATIVO">Ativo</option>
            <option value="INATIVO">Inativo</option>
            <option value="BLOQUEADO">Bloqueado</option>

        </select>

    </div>

</div>

<label>DATA NASCIMENTO / FUNDAÇÃO</label>

<input type="date"
       name="dataNascimentoFundacao">

<!-- FLAGS -->

<div class="flags">

    <label>

        <input type="checkbox"
               name="issRetidoFonte">

        ISS Retido

    </label>

    <label>

        <input type="checkbox"
               name="consumidorFinal">

        Consumidor Final

    </label>

    <label>

        <input type="checkbox"
               name="produtorRural">

        Produtor Rural

    </label>

</div>

<!-- ================= ENDEREÇO ================= -->

<h3>Endereço</h3>

<div class="row">

    <div style="width:180px;">

        <label>CEP</label>

        <input id="cep"
               name="cep"
               onblur="buscarCep()">

    </div>

    <div style="width:120px;">

        <label>UF</label>

        <select id="uf"
                name="uf">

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

    <div style="flex:1;">

        <label>CIDADE</label>

        <input id="municipio"
               name="municipio">

    </div>

</div>

<div>

    <label>BAIRRO</label>

    <input id="bairro"
           name="bairro">

</div>

<div class="row">

    <div style="flex:1;">

        <label>LOGRADOURO</label>

        <input id="logradouro"
               name="logradouro">

    </div>

    <div style="width:120px;">

        <label>NÚMERO</label>

        <input name="numero">

    </div>

</div>

<div>

    <label>COMPLEMENTO</label>

    <input name="complemento">

</div>

<!-- ================= CONTATO ================= -->

<h3>Contato</h3>

<div class="row">

    <div style="width:220px;">

        <label>TELEFONE</label>

        <input id="telefone"
               name="telefone"
               oninput="mascaraTel()">

    </div>

    <div style="flex:1;">

        <label>EMAIL</label>

        <input type="email"
               name="email">

    </div>

</div>

<!-- ================= OBS ================= -->

<h3>Observações</h3>

<textarea name="observacao"></textarea>

<button class="btn"
        type="submit">

    Salvar Cliente

</button>

</form>

</div>

</div>

<script>

/* ================= CEP ================= */

function buscarCep(){

    let cep =
        document.getElementById("cep")
        .value
        .replace(/\D/g,'');

    if(cep.length !== 8){
        return;
    }

    fetch("https://viacep.com.br/ws/" + cep + "/json/")

    .then(r => r.json())

    .then(d => {

        if(d.erro){
            alert("CEP não encontrado");
            return;
        }

        document.getElementById("logradouro").value =
            d.logradouro || "";

        document.getElementById("bairro").value =
            d.bairro || "";

        document.getElementById("uf").value =
            d.uf || "";

        document.getElementById("municipio").value =
            d.localidade || "";

    })

    .catch(() => {

        alert("Erro ao buscar CEP");

    });

}

/* ================= CPF/CNPJ ================= */

function mascaraDoc(){

    let tipo =
        document.getElementById("tipoPessoa").value;

    let campo =
        document.getElementById("documento");

    let v =
        campo.value.replace(/\D/g,'');

    if(tipo === "PF"){

        v = v
            .replace(/(\d{3})(\d)/,'$1.$2')
            .replace(/(\d{3})(\d)/,'$1.$2')
            .replace(/(\d{3})(\d{1,2})$/,'$1-$2');

    }else{

        v = v
            .replace(/^(\d{2})(\d)/,'$1.$2')
            .replace(/^(\d{2})\.(\d{3})(\d)/,'$1.$2.$3')
            .replace(/\.(\d{3})(\d)/,'.$1/$2')
            .replace(/(\d{4})(\d)/,'$1-$2');

    }

    campo.value = v;

}

/* ================= TELEFONE ================= */

function mascaraTel(){

    let campo =
        document.getElementById("telefone");

    let v =
        campo.value.replace(/\D/g,'');

    if(v.length <= 10){

        v = v
            .replace(/(\d{2})(\d)/,"($1) $2")
            .replace(/(\d{4})(\d)/,"$1-$2");

    }else{

        v = v
            .replace(/(\d{2})(\d)/,"($1) $2")
            .replace(/(\d{5})(\d)/,"$1-$2");

    }

    campo.value = v;

}

</script>

</body>
</html>