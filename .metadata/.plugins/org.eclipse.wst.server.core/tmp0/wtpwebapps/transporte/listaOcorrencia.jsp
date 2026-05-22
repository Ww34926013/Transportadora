<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>
<meta charset="UTF-8">
<title>Ocorrências do Frete</title>

<style>

:root{
    --bg:#0f172a;
    --panel:#111827;
    --line:#1e293b;
    --primary:#2563eb;
    --danger:#dc2626;
    --text:#ffffff;
    --muted:#94a3b8;
}

body{
    margin:0;
    background:var(--bg);
    color:var(--text);
    font-family:Arial,sans-serif;
}

.container{
    width:95%;
    margin:30px auto;
}

.card{
    background:var(--panel);
    padding:25px;
    border-radius:12px;
}

.topo{
    display:flex;
    justify-content:space-between;
    align-items:center;
    flex-wrap:wrap;
    margin-bottom:20px;
    gap:15px;
}

.voltar{
    color:#93c5fd;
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
    font-weight:bold;
    color:white;
}

.btn-novo{
    background:var(--primary);
}

.btn-delete{
    background:var(--danger);
}

table{
    width:100%;
    border-collapse:collapse;
}

th, td{
    padding:12px;
    border-bottom:1px solid var(--line);
}

th{
    background:#1e293b;
    text-align:left;
}

tr:hover{
    background:#172033;
}

.vazio{
    text-align:center;
    padding:30px;
    color:var(--muted);
}

/* TIPOS ANIMADOS */

.rota-animada{
    display:inline-block;
    animation:andar 1s infinite;
    color:#facc15;
    font-weight:bold;
}

@keyframes andar{
    0%{transform:translateX(-3px);}
    50%{transform:translateX(3px);}
    100%{transform:translateX(-3px);}
}

/* BADGES */

.badge{
    padding:5px 10px;
    border-radius:999px;
    font-size:12px;
    font-weight:bold;
    display:inline-block;
}

.saida{background:#2563eb;}
.rota{background:#d97706;}
.tentativa{background:#9333ea;}
.entrega{background:#16a34a;}
.avaria{background:#dc2626;}
.extravio{background:#991b1b;}
.outros{background:#475569;}

small{
    color:var(--muted);
}

</style>
</head>

<body>

<div class="container">

<div class="card">

<!-- TOPO -->
<div class="topo">

    <div>

        <a href="FreteServlet?action=listar" class="voltar">
            ← Voltar para Fretes
        </a>

        <h2>📍 Ocorrências do Frete</h2>

        <small>Frete ID: ${freteId}</small>

    </div>

    <button class="btn btn-novo"
        onclick="window.location.href='OcorrenciaServlet?action=novo&freteId=${freteId}'">

        ➕ Nova Ocorrência

    </button>

</div>

<!-- TABELA -->
<table>

<thead>
<tr>
    <th>ID</th>
    <th>Tipo</th>
    <th>Data/Hora</th>
    <th>Cidade</th>
    <th>Descrição</th>
    <th>Recebedor</th>
    <th>Ações</th>
</tr>
</thead>

<tbody>

<c:choose>

<c:when test="${empty listaOcorrencias}">
<tr>
    <td colspan="7" class="vazio">
        Nenhuma ocorrência cadastrada.
    </td>
</tr>
</c:when>

<c:otherwise>

<c:forEach var="o" items="${listaOcorrencias}">

<tr>

    <td>${o.id}</td>

    <!-- TIPO COM VEÍCULOS -->
    <td>

        <c:choose>

            <c:when test="${o.tipoOcorrencia eq 'Saída do Pátio'}">
                🚚 Saída do Pátio
            </c:when>

            <c:when test="${o.tipoOcorrencia eq 'Em Rota'}">
                <span class="rota-animada">🚛💨 Em Rota</span>
            </c:when>

            <c:when test="${o.tipoOcorrencia eq 'Entrega Realizada'}">
                🚐✔ Entrega Realizada
            </c:when>

            <c:when test="${o.tipoOcorrencia eq 'Tentativa de Entrega'}">
                🚚⚠ Tentativa
            </c:when>

            <c:when test="${o.tipoOcorrencia eq 'Avaria'}">
                🚛🛠 Avaria
            </c:when>

            <c:when test="${o.tipoOcorrencia eq 'Extravio'}">
                ❌ Extravio
            </c:when>

            <c:otherwise>
                📦 Outros
            </c:otherwise>

        </c:choose>

    </td>

    <!-- DATA -->
    <td>
        ${o.dataHora}
    </td>

    <!-- CIDADE -->
    <td>
        ${o.municipio}/${o.uf}
    </td>

    <!-- DESCRIÇÃO -->
    <td>
        <c:choose>
            <c:when test="${empty o.descricao}">-</c:when>
            <c:otherwise>${o.descricao}</c:otherwise>
        </c:choose>
    </td>

    <!-- RECEBEDOR -->
    <td>

        <c:choose>

            <c:when test="${empty o.nomeRecebedor}">
                -
            </c:when>

            <c:otherwise>

                👤 ${o.nomeRecebedor}
                <br>
                <small>${o.documentoRecebedor}</small>

            </c:otherwise>

        </c:choose>

    </td>

    <!-- AÇÕES -->
    <td>

        <form action="OcorrenciaServlet"
              method="post"
              onsubmit="return confirm('Excluir ocorrência?')">

            <input type="hidden" name="action" value="excluir">
            <input type="hidden" name="id" value="${o.id}">
            <input type="hidden" name="freteId" value="${freteId}">

            <button class="btn btn-delete">
                🗑 Excluir
            </button>

        </form>

    </td>

</tr>

</c:forEach>

</c:otherwise>

</c:choose>

</tbody>

</table>

</div>

</div>

</body>
</html>