<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>

<meta charset="UTF-8">

<title>Editar Frete</title>

<style>

:root{
    --bg:#0a0a0f;
    --panel:#121218;
    --border:#1c1c24;
    --text:#e6e6e6;
    --input:#16161d;
    --primary:#3b82f6;
    --success:#22c55e;
    --error:#ef4444;
}

body{
    background:var(--bg);
    color:var(--text);
    font-family:'Segoe UI',Arial,sans-serif;
    margin:0;
    min-height:100vh;
}

.container{
    width:100%;
    max-width:1200px;
    margin:auto;
    padding:30px;
    box-sizing:border-box;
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

h3{
    margin-top:30px;
    margin-bottom:15px;
    color:#ccc;
    border-bottom:1px solid var(--border);
    padding-bottom:8px;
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
    box-sizing:border-box;
    margin-bottom:15px;
}

input:focus,
select:focus,
textarea:focus{
    outline:none;
    border-color:var(--primary);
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
    padding:12px;
    cursor:pointer;
    font-weight:bold;
}

.btn-salvar{
    background:var(--primary);
    color:#fff;
    width:100%;
    margin-top:15px;
}

.btn-salvar:hover{
    opacity:0.9;
}

.voltar{
    display:inline-block;
    margin-bottom:20px;
    color:#3b82f6;
    text-decoration:none;
    font-weight:bold;
}

.msg{
    padding:12px;
    border-radius:8px;
    margin-bottom:20px;
}

.msg-erro{
    background:rgba(239,68,68,0.1);
    border:1px solid var(--error);
    color:var(--error);
}

@media(max-width:900px){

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

<a href="FreteServlet?action=listar"
   class="voltar">

   ← Voltar para Lista

</a>

<h2>Editar Frete</h2>

<c:if test="${not empty erro}">
    <div class="msg msg-erro">
        ${erro}
    </div>
</c:if>

<form action="FreteServlet"
      method="post">

<input type="hidden"
       name="action"
       value="atualizar">

<input type="hidden"
       name="id"
       value="${frete.id}">

<!-- CLIENTES -->
<h3>Clientes</h3>

<div class="grid-2">

    <!-- REMETENTE -->
    <div>

        <label>REMETENTE</label>

        <select name="remetenteId" required>

            <c:forEach var="c" items="${listaRemetentes}">

                <option value="${c.id}"
                    ${frete.remetenteId == c.id ? 'selected' : ''}>

                    ${c.razaoSocial}
                    -
                    ${c.documento}
                    -
                    ${c.tipoCliente}

                </option>

            </c:forEach>

        </select>

    </div>

    <!-- DESTINATÁRIO -->
    <div>

        <label>DESTINATÁRIO</label>

        <select name="destinatarioId" required>

            <c:forEach var="c" items="${listaDestinatarios}">

                <option value="${c.id}"
                    ${frete.destinatarioId == c.id ? 'selected' : ''}>

                    ${c.razaoSocial}
                    -
                    ${c.documento}
                    -
                    ${c.tipoCliente}

                </option>

            </c:forEach>

        </select>

    </div>

</div>

<!-- TRANSPORTE -->
<h3>Transporte</h3>

<div class="grid-2">

    <div>

        <label>MOTORISTA</label>

        <select name="motoristaId" required>

            <c:forEach var="m" items="${listaMotoristas}">

                <option value="${m.id}"
                    ${frete.motoristaId == m.id ? 'selected' : ''}>

                    ${m.nome}
                    -
                    ${m.cpf}

                </option>

            </c:forEach>

        </select>

    </div>

    <div>

        <label>VEÍCULO</label>

        <select name="veiculoId" required>

            <c:forEach var="v" items="${listaVeiculos}">

                <option value="${v.id}"
                    ${frete.veiculoId == v.id ? 'selected' : ''}>

                    ${v.placa}

                </option>

            </c:forEach>

        </select>

    </div>

</div>

<!-- ORIGEM -->
<h3>Origem</h3>

<div class="grid-2">

    <div>

        <label>UF ORIGEM</label>

        <select name="origemUf" required>

            <option value="PE" ${frete.origemUf == 'PE' ? 'selected' : ''}>PE</option>
            <option value="SP" ${frete.origemUf == 'SP' ? 'selected' : ''}>SP</option>
            <option value="RJ" ${frete.origemUf == 'RJ' ? 'selected' : ''}>RJ</option>
            <option value="MG" ${frete.origemUf == 'MG' ? 'selected' : ''}>MG</option>

        </select>

    </div>

    <div>

        <label>CIDADE ORIGEM</label>

        <input type="text"
               name="origemMunicipio"
               value="${frete.origemMunicipio}"
               required>

    </div>

</div>

<!-- DESTINO -->
<h3>Destino</h3>

<div class="grid-2">

    <div>

        <label>UF DESTINO</label>

        <select name="destinoUf" required>

            <option value="PE" ${frete.destinoUf == 'PE' ? 'selected' : ''}>PE</option>
            <option value="SP" ${frete.destinoUf == 'SP' ? 'selected' : ''}>SP</option>
            <option value="RJ" ${frete.destinoUf == 'RJ' ? 'selected' : ''}>RJ</option>
            <option value="MG" ${frete.destinoUf == 'MG' ? 'selected' : ''}>MG</option>

        </select>

    </div>

    <div>

        <label>CIDADE DESTINO</label>

        <input type="text"
               name="destinoMunicipio"
               value="${frete.destinoMunicipio}"
               required>

    </div>

</div>

<!-- CARGA -->
<h3>Carga</h3>

<div class="grid-3">

    <div>

        <label>NATUREZA DA CARGA</label>

        <input type="text"
               name="naturezaCarga"
               value="${frete.naturezaCarga}"
               required>

    </div>

    <div>

        <label>PESO BRUTO (KG)</label>

        <input type="number"
               step="0.001"
               name="pesoBrutoKg"
               value="${frete.pesoBrutoKg}"
               required>

    </div>

    <div>

        <label>VOLUMES</label>

        <input type="number"
               name="volumes"
               value="${frete.volumes}"
               required>

    </div>

</div>

<!-- FINANCEIRO -->
<h3>Financeiro</h3>

<div class="grid-3">

    <div>

        <label>VALOR FRETE</label>

        <input type="number"
               step="0.01"
               name="valorFreteBruto"
               value="${frete.valorFreteBruto}"
               required>

    </div>

    <div>

        <label>ALÍQUOTA ICMS (%)</label>

        <input type="number"
               step="0.01"
               name="icmsAliquota"
               value="${frete.icmsAliquota}">

    </div>

    <div>

        <label>STATUS AUTOMÁTICO</label>

        <input type="text"
               value="${frete.status}"
               readonly>

    </div>

</div>

<!-- DATAS -->
<h3>Datas</h3>

<div class="grid-2">

    <div>

        <label>PREVISÃO ENTREGA</label>

        <input type="date"
               name="dataPrevistaEntrega"
               value="${frete.dataPrevistaEntrega}">

    </div>

    <div>

        <label>DATA ENTREGA REAL</label>

        <c:choose>

            <c:when test="${not empty frete.dataEntregaReal}">

                <input type="datetime-local"
                       name="dataEntregaReal"
                       value="${frete.dataEntregaReal.toString().substring(0,16)}">

            </c:when>

            <c:otherwise>

                <input type="datetime-local"
                       name="dataEntregaReal">

            </c:otherwise>

        </c:choose>

    </div>

</div>

<button type="submit"
        class="btn btn-salvar">

    Salvar Alterações

</button>

</form>

</div>

</div>

</body>
</html>