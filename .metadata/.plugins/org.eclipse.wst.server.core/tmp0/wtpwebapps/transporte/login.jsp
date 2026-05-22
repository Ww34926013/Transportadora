<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>
<meta charset="UTF-8">
<title>Login - ERP Transporte</title>

<style>
body {
    margin: 0;
    font-family: Arial;
    background: linear-gradient(135deg, #121212, #1e1e1e);
    color: #fff;
}

.container {
    width: 340px;
    margin: 120px auto;
}

.card {
    background: #1e1e1e;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 0 20px rgba(0,0,0,0.6);
}

h2 {
    text-align: center;
    margin-bottom: 20px;
}

input {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
    border: none;
    border-radius: 5px;
    background: #2c2c2c;
    color: #fff;
}

input:focus {
    outline: 2px solid #4CAF50;
}

button {
    width: 100%;
    padding: 10px;
    background: #4CAF50;
    border: none;
    border-radius: 5px;
    color: white;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    opacity: 0.9;
}

.erro {
    background: #e53935;
    padding: 10px;
    border-radius: 5px;
    text-align: center;
    margin-bottom: 10px;
    font-size: 14px;
}

.info {
    text-align: center;
    margin-top: 10px;
    font-size: 12px;
    color: #aaa;
}
</style>

</head>

<body>

<div class="container">
<div class="card">

<h2>Login</h2>

<!-- Se já estiver logado, redireciona -->
<c:if test="${not empty sessionScope.usuarioLogado}">
    <script>
        window.location.href = "index.jsp";
    </script>
</c:if>

<!-- Mensagem de erro (caso use no servlet depois) -->
<c:if test="${not empty erro}">
    <div class="erro">
        ${erro}
    </div>
</c:if>

<!-- FORM LOGIN -->
<form action="${pageContext.request.contextPath}/LoginServlet" method="post">

    <label>Email</label>
    <input type="email" name="email" placeholder="Digite seu email" required autofocus>

    <label>Senha</label>
    <input type="password" name="senha" placeholder="Digite sua senha" required>

    <button type="submit">Entrar</button>

</form>

<div class="info">
    Sistema ERP Transporte ©
</div>

</div>
</div>

</body>
</html>