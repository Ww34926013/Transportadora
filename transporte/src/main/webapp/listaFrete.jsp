<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>

<meta charset="UTF-8">

<title>Lista de Fretes</title>

<!-- JQUERY -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- DATATABLE -->
<link rel="stylesheet"
href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">

<script
src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

<style>

:root{
    --bg:#0f1115;
    --panel:#181b22;
    --border:#2a2f3a;
    --text:#f1f5f9;

    --primary:#3b82f6;
    --success:#22c55e;
    --warning:#f59e0b;
    --danger:#ef4444;
    --info:#06b6d4;
}

*{
    box-sizing:border-box;
}

body{
    margin:0;
    background:var(--bg);
    color:var(--text);
    font-family:'Segoe UI',Arial,sans-serif;
}

.container{
    width:95%;
    margin:30px auto;
}

.card{
    background:var(--panel);
    border:1px solid var(--border);
    border-radius:14px;
    padding:25px;
    overflow:auto;
}

.topo{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:25px;
    flex-wrap:wrap;
    gap:15px;
}

h2{
    margin:8px 0;
}

.voltar{
    color:#94a3b8;
    text-decoration:none;
    font-size:14px;
}

.voltar:hover{
    color:white;
}

.btn{
    border:none;
    padding:10px 14px;
    border-radius:8px;
    cursor:pointer;
    color:white;
    font-weight:600;
    transition:0.2s;
}

.btn:hover{
    transform:scale(1.03);
}

.btn-novo{
    background:var(--primary);
}

.btn-edit{
    background:var(--success);
}

.btn-delete{
    background:var(--danger);
}

.btn-view{
    background:var(--info);
}

.btn-unlock{
    background:var(--warning);
    color:#111;
}

.btn-disabled{
    opacity:0.4;
    cursor:not-allowed;
    pointer-events:none;
}

.actions{
    display:flex;
    gap:6px;
    flex-wrap:wrap;
}

.badge{
    padding:5px 10px;
    border-radius:999px;
    font-size:12px;
    font-weight:bold;
    display:inline-block;
}

.emitido{
    background:#1d4ed8;
}

.transito{
    background:#d97706;
}

.entregue{
    background:#15803d;
}

.cancelado{
    background:#b91c1c;
}

table.dataTable{
    color:white !important;
    border-collapse:collapse !important;
}

table.dataTable thead{
    background:#111827;
}

table.dataTable tbody tr{
    background:#1e293b;
    transition:0.2s;
}

table.dataTable tbody tr:hover{
    background:#334155;
}

table.dataTable td,
table.dataTable th{
    border-bottom:1px solid #2a2f3a !important;
}

.dataTables_wrapper{
    color:white;
}

.dataTables_filter input,
.dataTables_length select{
    background:#111827 !important;
    color:white !important;
    border:1px solid #374151 !important;
    border-radius:6px;
    padding:5px;
}

.dataTables_paginate .paginate_button{
    color:white !important;
}

.msg{
    padding:12px;
    border-radius:8px;
    margin-bottom:20px;
    font-weight:600;
}

.msg-ok{
    background:rgba(34,197,94,0.15);
    border:1px solid var(--success);
    color:var(--success);
}

.msg-erro{
    background:rgba(239,68,68,0.15);
    border:1px solid var(--danger);
    color:var(--danger);
}

@media(max-width:900px){

    .topo{
        flex-direction:column;
        align-items:flex-start;
    }

    table{
        font-size:12px;
    }

    .btn{
        padding:8px 10px;
    }
}

</style>

</head>

<body>

<div class="container">

<div class="card">

<div class="topo">

    <div>

        <a href="index.jsp"
           class="voltar">

            ← Voltar

        </a>

        <h2>🚚 Lista de Fretes</h2>

    </div>

    <button class="btn btn-novo"
        onclick="window.location.href='FreteServlet?action=novo'">

        ➕ Novo Frete

    </button>

</div>

<!-- SUCESSO -->
<c:if test="${param.sucesso == '1'}">

    <div class="msg msg-ok">

        Operação realizada com sucesso!

    </div>

</c:if>

<!-- ERRO -->
<c:if test="${not empty erro}">

    <div class="msg msg-erro">

        ${erro}

    </div>

</c:if>

<table id="tabelaFretes" class="display">

<thead>

<tr>

    <th>ID</th>
    <th>Nº Frete</th>
    <th>Origem</th>
    <th>Destino</th>
    <th>Carga</th>
    <th>Peso</th>
    <th>Volumes</th>
    <th>Valor</th>
    <th>ICMS</th>
    <th>Total</th>
    <th>Status</th>
    <th>Ações</th>

</tr>

</thead>

<tbody>

<c:forEach var="f" items="${listaFretes}">

<tr id="row-${f.id}">

    <td>${f.id}</td>

    <td>
        <strong>${f.numeroFrete}</strong>
    </td>

    <td>
        ${f.origemMunicipio}/${f.origemUf}
    </td>

    <td>
        ${f.destinoMunicipio}/${f.destinoUf}
    </td>

    <td>${f.naturezaCarga}</td>

    <td>${f.pesoBrutoKg} KG</td>

    <td>${f.volumes}</td>

    <td>
        R$ ${f.valorFreteBruto}
    </td>

    <td>
        R$ ${f.icmsValor}
    </td>

    <td>
        <strong>
            R$ ${f.valorTotal}
        </strong>
    </td>

    <td>

        <c:choose>

            <c:when test="${f.status eq 'Emitido'}">

                <span class="badge emitido">
                    Emitido
                </span>

            </c:when>

            <c:when test="${f.status eq 'Em Trânsito'}">

                <span class="badge transito">
                    Em Trânsito
                </span>

            </c:when>

            <c:when test="${f.status eq 'Entregue'}">

                <span class="badge entregue">
                    Entregue
                </span>

            </c:when>

            <c:otherwise>

                <span class="badge cancelado">
                    Cancelado
                </span>

            </c:otherwise>

        </c:choose>

    </td>

    <td>

        <div class="actions">

            <c:choose>

                <c:when test="${f.status eq 'Entregue'}">

                    <!-- DESBLOQUEAR -->
                    <button class="btn btn-unlock"
                        onclick="desbloquear(${f.id})"
                        id="unlock-${f.id}">

                        🔓 Desbloquear

                    </button>

                    <!-- EDITAR -->
                    <button class="btn btn-edit btn-disabled"
                        id="edit-${f.id}"
                        onclick="editar(${f.id})">

                        ✏️

                    </button>

                    <!-- OCORRÊNCIAS -->
                    <button class="btn btn-view"
                        onclick="ocorrencias(${f.id})">

                        📍

                    </button>

                    <!-- EXCLUIR -->
                    <button class="btn btn-delete btn-disabled"
                        id="delete-${f.id}"
                        onclick="excluir(this, ${f.id})">

                        🗑

                    </button>

                </c:when>

                <c:otherwise>

                    <!-- EDITAR -->
                    <button class="btn btn-edit"
                        onclick="editar(${f.id})">

                        ✏️

                    </button>

                    <!-- OCORRÊNCIAS -->
                    <button class="btn btn-view"
                        onclick="ocorrencias(${f.id})">

                        📍

                    </button>

                    <!-- EXCLUIR -->
                    <button class="btn btn-delete"
                        onclick="excluir(this, ${f.id})">

                        🗑

                    </button>

                </c:otherwise>

            </c:choose>

        </div>

    </td>

</tr>

</c:forEach>

</tbody>

</table>

</div>

</div>

<script>

let tabela;

$(document).ready(function() {

    tabela = $('#tabelaFretes').DataTable({

        responsive:true,

        pageLength:10,

        order:[[0, "desc"]],

        language:{

            url:"https://cdn.datatables.net/plug-ins/1.13.6/i18n/pt-BR.json"
        }

    });

});

/* =========================
   DESBLOQUEAR
========================= */

function desbloquear(id){

    let confirmar = confirm(

        "Deseja desbloquear este frete?\n\n" +
        "Após desbloquear será possível editar e excluir."
    );

    if(!confirmar){
        return;
    }

    // BOTÕES
    const btnEdit =
        document.getElementById("edit-" + id);

    const btnDelete =
        document.getElementById("delete-" + id);

    const btnUnlock =
        document.getElementById("unlock-" + id);

    // REMOVE BLOQUEIO
    btnEdit.classList.remove("btn-disabled");

    btnDelete.classList.remove("btn-disabled");

    // REMOVE BOTÃO DESBLOQUEAR
    btnUnlock.remove();
}

/* =========================
   EDITAR
========================= */

function editar(id){

    const btn =
        document.getElementById("edit-" + id);

    if(btn && btn.classList.contains("btn-disabled")){

        alert(
            "Frete bloqueado.\n\n" +
            "Clique em DESBLOQUEAR primeiro."
        );

        return;
    }

    window.location.href =
        "FreteServlet?action=editar&id=" + id;
}

/* =========================
   OCORRÊNCIAS
========================= */

function ocorrencias(id){

    window.location.href =
        "OcorrenciaServlet?action=listar&freteId=" + id;
}

/* =========================
   EXCLUIR
========================= */

function excluir(btn, id){

    if(btn.classList.contains("btn-disabled")){

        alert(
            "Frete bloqueado.\n\n" +
            "Clique em DESBLOQUEAR primeiro."
        );

        return;
    }

    if(confirm("Deseja excluir este frete?")){

        let row =
            $(btn).closest('tr');

        fetch("FreteServlet", {

            method:"POST",

            headers:{

                "Content-Type":
                "application/x-www-form-urlencoded"
            },

            body:
                "action=excluir&id=" + id

        })

        .then(response => {

            if(response.ok){

                tabela.row(row)
                      .remove()
                      .draw();

            }else{

                alert("Erro ao excluir frete.");
            }

        })

        .catch(() => {

            alert("Erro na requisição.");
        });
    }
}

/* =========================
   AUTO FECHAR MENSAGEM
========================= */

setTimeout(() => {

    const msg =
        document.querySelector(".msg");

    if(msg){

        msg.style.transition =
            "opacity 0.5s ease";

        msg.style.opacity = "0";

        setTimeout(() => {

            msg.remove();

        }, 500);
    }

}, 4000);

</script>

</body>
</html>