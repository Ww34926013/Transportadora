<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>

<meta charset="UTF-8">

<title>Novo Frete</title>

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
    --warning:#f59e0b;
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

.msg-ok{
    background:rgba(34,197,94,0.1);
    border:1px solid var(--success);
    color:var(--success);
}

.info-status{
    background:rgba(245,158,11,0.1);
    border:1px solid var(--warning);
    color:#fbbf24;
    padding:12px;
    border-radius:8px;
    margin-bottom:20px;
    font-size:14px;
}

.total-box{
    background:#0f172a;
    border:1px solid #1e293b;
    border-radius:10px;
    padding:15px;
    margin-top:10px;
}

.total-valor{
    font-size:24px;
    font-weight:bold;
    color:#22c55e;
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

<h2>Novo Cadastro de Frete</h2>

<div class="info-status">

    O status será definido automaticamente:

    <br><br>

    • Sem entrega real → <b>EM TRÂNSITO</b>

    <br>

    • Entregue dentro da previsão → <b>ENTREGUE</b>

    <br>

    • Entregue após a previsão → <b>ATRASADO</b>

</div>

<c:if test="${not empty erro}">
    <div class="msg msg-erro">
        ${erro}
    </div>
</c:if>

<c:if test="${param.sucesso == '1'}">
    <div class="msg msg-ok">
        Frete cadastrado com sucesso!
    </div>
</c:if>

<form action="FreteServlet"
      method="post">

<input type="hidden"
       name="action"
       value="salvar">

<!-- CLIENTES -->
<h3>Clientes</h3>

<div class="grid-2">

    <div>

        <label>REMETENTE</label>

        <select name="remetenteId" required>

            <option value="">
                Selecione...
            </option>

            <c:forEach var="c" items="${listaRemetentes}">

                <option value="${c.id}">

                    ${c.razaoSocial}
                    -
                    ${c.documento}
                    -
                    ${c.tipoCliente}

                </option>

            </c:forEach>

        </select>

    </div>

    <div>

        <label>DESTINATÁRIO</label>

        <select name="destinatarioId" required>

            <option value="">
                Selecione...
            </option>

            <c:forEach var="c" items="${listaDestinatarios}">

                <option value="${c.id}">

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

            <option value="">
                Selecione...
            </option>

            <c:forEach var="m" items="${listaMotoristas}">

                <option value="${m.id}">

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

            <option value="">
                Selecione...
            </option>

            <c:forEach var="v" items="${listaVeiculos}">

                <option value="${v.id}">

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

            <option value="">Selecione</option>

            <option>AC</option>
            <option>AL</option>
            <option>AP</option>
            <option>AM</option>
            <option>BA</option>
            <option>CE</option>
            <option>DF</option>
            <option>ES</option>
            <option>GO</option>
            <option>MA</option>
            <option>MT</option>
            <option>MS</option>
            <option>MG</option>
            <option>PA</option>
            <option>PB</option>
            <option>PR</option>
            <option>PE</option>
            <option>PI</option>
            <option>RJ</option>
            <option>RN</option>
            <option>RS</option>
            <option>RO</option>
            <option>RR</option>
            <option>SC</option>
            <option>SP</option>
            <option>SE</option>
            <option>TO</option>

        </select>

    </div>

    <div>

        <label>CIDADE ORIGEM</label>

        <input type="text"
               name="origemMunicipio"
               placeholder="Ex: Recife"
               required>

    </div>

</div>

<!-- DESTINO -->
<h3>Destino</h3>

<div class="grid-2">

    <div>

        <label>UF DESTINO</label>

        <select name="destinoUf" required>

            <option value="">Selecione</option>

            <option>AC</option>
            <option>AL</option>
            <option>AP</option>
            <option>AM</option>
            <option>BA</option>
            <option>CE</option>
            <option>DF</option>
            <option>ES</option>
            <option>GO</option>
            <option>MA</option>
            <option>MT</option>
            <option>MS</option>
            <option>MG</option>
            <option>PA</option>
            <option>PB</option>
            <option>PR</option>
            <option>PE</option>
            <option>PI</option>
            <option>RJ</option>
            <option>RN</option>
            <option>RS</option>
            <option>RO</option>
            <option>RR</option>
            <option>SC</option>
            <option>SP</option>
            <option>SE</option>
            <option>TO</option>

        </select>

    </div>

    <div>

        <label>CIDADE DESTINO</label>

        <input type="text"
               name="destinoMunicipio"
               placeholder="Ex: São Paulo"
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
               required>

    </div>

    <div>

        <label>PESO BRUTO (KG)</label>

        <input type="number"
               step="0.001"
               name="pesoBrutoKg"
               required>

    </div>

    <div>

        <label>VOLUMES</label>

        <input type="number"
               name="volumes"
               value="1"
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
               id="valorFreteBruto"
               required>

    </div>

    <div>

        <label>ALÍQUOTA ICMS (%)</label>

        <input type="number"
               step="0.01"
               name="icmsAliquota"
               id="icmsAliquota"
               value="0">

    </div>

    <div>

        <label>ICMS CALCULADO</label>

        <input type="text"
               id="icmsValor"
               readonly>

    </div>

</div>

<div class="total-box">

    <div>Total do Frete</div>

    <div class="total-valor" id="valorTotal">

        R$ 0,00

    </div>

</div>

<!-- DATAS -->
<h3>Datas</h3>

<div class="grid-2">

    <div>

        <label>PREVISÃO ENTREGA</label>

        <input type="date"
               name="dataPrevistaEntrega"
               id="dataPrevistaEntrega">

    </div>

    <div>

        <label>DATA ENTREGA REAL</label>

        <input type="datetime-local"
               name="dataEntregaReal"
               id="dataEntregaReal">

    </div>

</div>

<button type="submit"
        class="btn btn-salvar">

    Finalizar Cadastro

</button>

</form>

</div>

</div>

<script>

/* =========================
   CALCULAR ICMS E TOTAL
========================= */

const valorFrete =
    document.getElementById("valorFreteBruto");

const icms =
    document.getElementById("icmsAliquota");

function calcularTotal(){

    let valor =
        parseFloat(valorFrete.value) || 0;

    let aliquota =
        parseFloat(icms.value) || 0;

    let valorIcms =
        (valor * aliquota) / 100;

    let total =
        valor + valorIcms;

    document.getElementById("icmsValor").value =
        "R$ " + valorIcms.toFixed(2);

    document.getElementById("valorTotal").innerHTML =
        "R$ " + total.toFixed(2);
}

valorFrete.addEventListener(
    "input",
    calcularTotal
);

icms.addEventListener(
    "input",
    calcularTotal
);

/* =========================
   VALIDAÇÃO DAS DATAS
========================= */

document.querySelector("form")
.addEventListener("submit", function(e){

    let previsao =
        document.getElementById(
            "dataPrevistaEntrega"
        ).value;

    let entrega =
        document.getElementById(
            "dataEntregaReal"
        ).value;

    if(previsao && entrega){

        let dataPrevista =
            new Date(previsao);

        let dataEntrega =
            new Date(entrega);

        if(dataEntrega < dataPrevista){

            let confirmar = confirm(

                "A entrega real está antes da previsão.\n\n" +
                "Deseja continuar?"
            );

            if(!confirmar){

                e.preventDefault();
            }
        }
    }
});

</script>

</body>
</html>