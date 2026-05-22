<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Lista de Motoristas</title>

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

.suspenso {
    background:#f59e0b;
    color:#fff;
}

.msg-sucesso{
    background:#14532d;
    color:#bbf7d0;
    padding:10px;
    border-radius:5px;
    margin-bottom:15px;
}

.msg-erro{
    background:#7f1d1d;
    color:#fecaca;
    padding:10px;
    border-radius:5px;
    margin-bottom:15px;
}

</style>

</head>

<body>

<div class="container">
<div class="card">

<a href="index.jsp" style="color:#4CAF50;">
    ← Voltar
</a>

<h2>Lista de Motoristas</h2>

<!-- BOTÃO NOVO -->
<div style="text-align:right; margin-bottom:15px;">

    <button class="btn-novo"
        onclick="window.location.href='MotoristaServlet?action=novo'">

        ➕ Novo Motorista

    </button>

</div>

<!-- SUCESSO -->
<c:if test="${param.sucesso == '1'}">

    <div class="msg-sucesso">

        Operação realizada com sucesso!

    </div>

</c:if>

<!-- ERRO -->
<c:if test="${not empty erro}">

    <div class="msg-erro">

        ${erro}

    </div>

</c:if>

<table id="tabelaMotoristas" class="display">

<thead>
<tr>

    <th>ID</th>
    <th>Nome</th>
    <th>CPF</th>
    <th>CNH</th>
    <th>Categoria</th>
    <th>Status</th>
    <th>Usuário</th>
    <th>Ações</th>

</tr>
</thead>

<tbody>

<c:forEach var="m" items="${listaMotoristas}">

<tr>

    <td>${m.id}</td>

    <td>
        ${m.nome}
    </td>

    <td>
        ${m.cpf}
    </td>

    <td>
        ${m.cnhNumero}
    </td>

    <td>
        ${m.cnhCategoria}
    </td>

    <td>

        <c:choose>

            <c:when test="${m.status eq 'Ativo'}">

                <span class="badge ativo">

                    ${m.status}

                </span>

            </c:when>

            <c:when test="${m.status eq 'Inativo'}">

                <span class="badge inativo">

                    ${m.status}

                </span>

            </c:when>

            <c:otherwise>

                <span class="badge suspenso">

                    ${m.status}

                </span>

            </c:otherwise>

        </c:choose>

    </td>

    <td>
        ${m.usuarioNome}
    </td>

    <td>

        <!-- EDITAR -->
        <button class="btn-edit"
            onclick="editar(${m.id})">

            ✏️

        </button>

        <!-- EXCLUIR -->
        <button class="btn-delete"
            onclick="excluir(this, ${m.id})">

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

$(document).ready(function() {

    $('#tabelaMotoristas').DataTable({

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
        "MotoristaServlet?action=editar&id=" + id;
}

/*
 * EXCLUIR
 */
function excluir(btn, id){

    if(confirm("Deseja excluir este motorista?")){

        let row = $(btn).closest('tr');

        fetch("MotoristaServlet", {

            method: "POST",

            headers: {

                "Content-Type":
                "application/x-www-form-urlencoded"
            },

            body:
                "action=excluir&id=" + id

        })

        .then(async response => {

            let mensagem =
                await response.text();

            /*
             * SUCESSO
             */
            if(response.ok){

                let tabela =
                    $('#tabelaMotoristas').DataTable();

                tabela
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