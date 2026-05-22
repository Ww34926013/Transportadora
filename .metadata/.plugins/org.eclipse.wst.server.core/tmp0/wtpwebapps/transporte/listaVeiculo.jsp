<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c"
uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Lista de Veículos</title>

<!-- JQUERY -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- DATATABLE -->
<link rel="stylesheet"
href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">

<script
src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

<style>

body{
    background:#121212;
    color:#fff;
    font-family:Arial;
}

.container{
    width:90%;
    margin:40px auto;
}

.card{
    background:#1e1e1e;
    padding:20px;
    border-radius:10px;
}

h2{
    margin-bottom:15px;
}

button{
    padding:6px 10px;
    border:none;
    border-radius:5px;
    cursor:pointer;
}

button:hover{
    opacity:0.8;
}

.btn-edit{
    background:#4CAF50;
    color:white;
}

.btn-delete{
    background:#e53935;
    color:white;
}

.btn-novo{
    background:#2196F3;
    color:white;
    padding:8px 12px;
    border-radius:5px;
}

.dataTables_wrapper{
    color:#fff;
}

table.dataTable{
    color:#fff;
}

.badge{
    padding:4px 8px;
    border-radius:5px;
    font-size:12px;
    font-weight:bold;
}

.disponivel{
    background:#22c55e;
    color:#fff;
}

.manutencao{
    background:#ef4444;
    color:#fff;
}

.viagem{
    background:#f59e0b;
    color:#fff;
}

</style>

</head>

<body>

<div class="container">
<div class="card">

<c:url value="/index.jsp" var="home"/>

<a href="${home}" style="color:#4CAF50;">
    ← Voltar
</a>

<h2>Lista de Veículos</h2>

<!-- BOTAO NOVO -->
<div style="text-align:right; margin-bottom:15px;">

    <button class="btn-novo"
        onclick="window.location.href='VeiculoServlet?action=novo'">

        ➕ Novo Veículo

    </button>

</div>

<!-- MENSAGEM -->
<c:if test="${not empty erro}">

    <div style="
        color:#ff5252;
        margin-bottom:10px;
        font-weight:bold;">

        ${erro}

    </div>

</c:if>

<table id="tabelaVeiculos" class="display">

<thead>
<tr>

    <th>ID</th>
    <th>Placa</th>
    <th>Tipo</th>
    <th>Status</th>
    <th>Capacidade KG</th>
    <th>Cadastrado Por</th>
    <th>Ações</th>

</tr>
</thead>

<tbody>

<c:forEach var="v"
items="${listaVeiculos}">

<tr>

    <td>${v.id}</td>

    <td>
        <c:out value="${v.placa}" />
    </td>

    <td>
        <c:out value="${v.tipo}" />
    </td>

    <td>

        <c:choose>

            <c:when test="${v.status eq 'Disponível'}">

                <span class="badge disponivel">
                    ${v.status}
                </span>

            </c:when>

            <c:when test="${v.status eq 'Manutenção'}">

                <span class="badge manutencao">
                    ${v.status}
                </span>

            </c:when>

            <c:otherwise>

                <span class="badge viagem">
                    ${v.status}
                </span>

            </c:otherwise>

        </c:choose>

    </td>

    <td>
        ${v.capacidadeKg}
    </td>

    <td>
        ${v.usuarioNome}
    </td>

    <td>

        <!-- EDITAR -->
        <button class="btn-edit"
            onclick="editar(${v.id})">

            ✏️

        </button>

        <!-- EXCLUIR -->
        <button class="btn-delete"
            onclick="excluir(this, ${v.id})">

            🗑

        </button>

    </td>

</tr>

</c:forEach>

</tbody>

</table>

</div>
</div>

<script>

/*
 * DATATABLE
 */
$(document).ready(function(){

    $('#tabelaVeiculos').DataTable({

        language: {
            url:
            "https://cdn.datatables.net/plug-ins/1.13.6/i18n/pt-BR.json"
        }

    });

});

/*
 * EDITAR
 */
function editar(id){

    window.location.href =
        "VeiculoServlet?action=editar&id=" + id;
}

/*
 * EXCLUIR
 */
function excluir(btn, id){

    if(confirm(
        "Deseja excluir este veículo?"
    )){

        let row =
            $(btn).closest('tr');

        fetch("VeiculoServlet", {

            method: "POST",

            headers: {

                "Content-Type":
                "application/x-www-form-urlencoded"
            },

            body:
                "action=excluir&id=" + id
        })

        .then(async response => {

            const msg =
                await response.text();

            /*
             * SUCESSO
             */
            if(response.ok){

                let tabela =
                    $('#tabelaVeiculos')
                    .DataTable();

                tabela
                    .row(row)
                    .remove()
                    .draw();

                alert(msg);

            } else {

                /*
                 * MENSAGEM BACKEND
                 */
                alert(msg);
            }
        })

        .catch(() => {

            alert(
                "Erro na requisição."
            );

        });
    }
}

</script>

</body>
</html>