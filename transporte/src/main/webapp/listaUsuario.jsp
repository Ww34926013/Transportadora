<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Lista de Usuários</title>

<!-- DataTables -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

<style>
body {
    background:#121212;
    color:#fff;
    font-family:Arial;
}

.container {
    width:80%;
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
</style>

</head>

<body>

<div class="container">
<div class="card">
<c:url value="/index.jsp" var="home"/>
<a href="${home}" style="color:#4CAF50;">← Voltar</a>

<h2>Lista de Usuários</h2>

<!-- Botão novo -->
<div style="text-align:right; margin-bottom:15px;">
    <button class="btn-novo"
        onclick="window.location.href='UsuarioServlet?action=novo'">
        ➕ Novo Usuário
    </button>
</div>

<!-- Mensagem de erro -->
<c:if test="${not empty erro}">
    <div style="color:#ff5252; margin-bottom:10px;">
        ${erro}
    </div>
</c:if>

<table id="tabelaUsuarios" class="display">
<thead>
<tr>
<th>ID</th>
<th>Nome</th>
<th>Email</th>
<th>País</th>
<th>Ações</th>
</tr>
</thead>

<tbody>
<c:forEach var="u" items="${listaUsuarios}">
<tr>
<td>${u.id}</td>
<td><c:out value="${u.nome}" /></td>
<td><c:out value="${u.email}" /></td>
<td><c:out value="${u.pais}" /></td>
<td>
    <button class="btn-edit" onclick="editar(${u.id})">✏️</button>
    <button class="btn-delete" onclick="excluir(this, ${u.id})">🗑</button>
</td>
</tr>
</c:forEach>
</tbody>
</table>

</div>
</div>

<script>
$(document).ready(function() {
    $('#tabelaUsuarios').DataTable({
        language: {
            url: "https://cdn.datatables.net/plug-ins/1.13.6/i18n/pt-BR.json"
        }
    });
});

// Editar
function editar(id){
    window.location.href = "UsuarioServlet?action=editar&id=" + id;
}

// Excluir (POST + remove linha)
function excluir(btn, id){
    if(confirm("Deseja excluir este usuário?")){

        let row = $(btn).closest('tr');

        fetch("UsuarioServlet", {
            method: "POST",
            headers: {
                "Content-Type": "application/x-www-form-urlencoded"
            },
            body: "action=excluir&id=" + id
        })
        .then(response => {
            if(response.ok){
                let tabela = $('#tabelaUsuarios').DataTable();
                tabela.row(row).remove().draw();
            } else {
                alert("Erro ao excluir usuário");
            }
        })
        .catch(() => {
            alert("Erro na requisição");
        });
    }
}
</script>

</body>
</html>