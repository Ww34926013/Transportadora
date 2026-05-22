<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Lista de Clientes</title>

<!-- DataTables -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<link rel="stylesheet"
href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">

<script
src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

<style>

body {
    background:#121212;
    color:#fff;
    font-family:Arial;
}

.container {
    width:90%;
    margin:40px auto;
}

.card {
    background:#1e1e1e;
    padding:20px;
    border-radius:10px;
}

h2 {
    margin-bottom:15px;
}

button {
    padding:6px 10px;
    border:none;
    border-radius:5px;
    cursor:pointer;
}

.btn-edit {
    background:#4CAF50;
    color:white;
}

.btn-delete {
    background:#e53935;
    color:white;
}

.btn-novo {
    background:#2196F3;
    color:white;
    padding:8px 12px;
    border-radius:5px;
}

button:hover {
    opacity:0.8;
}

.dataTables_wrapper {
    color:#fff;
}

table.dataTable {
    color:#fff;
}

.badge {
    padding:4px 8px;
    border-radius:5px;
    font-size:12px;
    font-weight:bold;
}

.ativo {
    background:#22c55e;
    color:#fff;
}

.inativo {
    background:#ef4444;
    color:#fff;
}

.bloqueado {
    background:#f59e0b;
    color:#fff;
}

/*
 * ALERTAS
 */
.alerta {

    padding:12px;
    border-radius:6px;
    margin-bottom:15px;
    font-weight:bold;
}

.alerta-sucesso {

    background:#14532d;
    color:#86efac;
}

.alerta-erro {

    background:#7f1d1d;
    color:#fecaca;
}

</style>

</head>

<body>

<div class="container">
<div class="card">

<a href="index.jsp" style="color:#4CAF50;">
    ← Voltar
</a>

<h2>Lista de Clientes</h2>

<!-- BOTAO NOVO -->
<div style="text-align:right; margin-bottom:15px;">

    <button class="btn-novo"
        onclick="window.location.href='ClienteServlet?action=novo'">

        ➕ Novo Cliente

    </button>

</div>

<!-- SUCESSO -->
<c:if test="${param.sucesso == '1'}">

    <div class="alerta alerta-sucesso">

        Operação realizada com sucesso!

    </div>

</c:if>

<!-- ERRO -->
<c:if test="${not empty erro}">

    <div class="alerta alerta-erro">

        ${erro}

    </div>

</c:if>

<table id="tabelaClientes" class="display">

<thead>

<tr>

    <th>ID</th>
    <th>Razão Social</th>
    <th>Nome Fantasia</th>
    <th>Documento</th>
    <th>Tipo</th>
    <th>Tipo Cliente</th>
    <th>Status</th>
    <th>Telefone</th>
    <th>Ações</th>

</tr>

</thead>

<tbody>

<c:forEach var="c" items="${listaClientes}">

<tr>

    <td>${c.id}</td>

    <td>
        <c:out value="${c.razaoSocial}" />
    </td>

    <td>
        <c:out value="${c.nomeFantasia}" />
    </td>

    <td>
        <c:out value="${c.documento}" />
    </td>

    <td>
        <c:out value="${c.tipoPessoa}" />
    </td>

    <td>
        <c:out value="${c.tipoCliente}" />
    </td>

    <td>

        <c:choose>

            <c:when test="${c.status eq 'Ativo'}">

                <span class="badge ativo">

                    Ativo

                </span>

            </c:when>

            <c:when test="${c.status eq 'Inativo'}">

                <span class="badge inativo">

                    Inativo

                </span>

            </c:when>

            <c:otherwise>

                <span class="badge bloqueado">

                    Bloqueado

                </span>

            </c:otherwise>

        </c:choose>

    </td>

    <td>
        <c:out value="${c.telefone}" />
    </td>

    <td>

        <!-- EDITAR -->
        <button class="btn-edit"
            onclick="editar(${c.id})">

            ✏️

        </button>

        <!-- EXCLUIR -->
        <button class="btn-delete"
            onclick="excluir(this, ${c.id})">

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

let table;

/*
 * DATATABLE
 */
$(document).ready(function() {

    table =
        $('#tabelaClientes').DataTable({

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

        "ClienteServlet?action=editar&id=" + id;
}

/*
 * EXCLUIR
 */
function excluir(btn, id){

    if(confirm("Deseja excluir este cliente?")){

        let row =

            $(btn).closest('tr');

        fetch("ClienteServlet", {

            method: "POST",

            headers: {

                "Content-Type":
                "application/x-www-form-urlencoded"
            },

            body:
                "action=excluir&id=" + id

        })

        .then(async response => {

            /*
             * MENSAGEM BACKEND
             */
            let mensagem =

                await response.text();

            /*
             * SUCESSO
             */
            if(response.ok){

                table
                    .row(row)
                    .remove()
                    .draw();

                alert(mensagem);

            } else {

                /*
                 * ERRO REGRA NEGOCIO
                 */
                alert(mensagem);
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