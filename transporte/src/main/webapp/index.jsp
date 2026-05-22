<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <title>Dashboard - ERP Transporte</title>

    <link rel="stylesheet" href="css/style.css">

    <script defer src="js/theme.js"></script>
    <script defer src="js/menu.js"></script>
</head>

<body>

<div class="loading" id="loading">
    <div class="spinner"></div>
</div>

<div class="layout">

    <%@ include file="layout/menu.jsp" %>

    <div class="content">

        <div class="topbar">
            <h2>Dashboard</h2>

            <button class="theme-toggle" onclick="toggleTheme()">
                🌓 Tema
            </button>
        </div>

        <div class="dashboard">

            <div class="card">👤 Usuários</div>
            <div class="card">🏢 Clientes</div>
            <div class="card">🚚 Motoristas</div>
            <div class="card">🚗 Veículos</div>

        </div>

    </div>

</div>

</body>
</html>