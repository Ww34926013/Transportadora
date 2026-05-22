<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>

<%
    List<String> permissoes =
        (List<String>) session.getAttribute("permissoes");

    if (permissoes == null) {
        permissoes = new java.util.ArrayList<>();
    }
%>

<div class="sidebar" id="sidebar">

    <button class="toggle" onclick="toggleMenu()">☰</button>

    <div class="logo">
        🚚 ERP Transporte
    </div>

    <ul class="menu">

        <li>
            <a href="<%= request.getContextPath() %>/index.jsp"
               onclick="showLoading()">
                🏠 <span>Dashboard</span>
            </a>
        </li>

        <li class="menu-title">CADASTROS</li>

        <% if (permissoes.contains("USUARIO_VER")) { %>
        <li>
            <a href="<%= request.getContextPath() %>/UsuarioServlet?action=listar"
               onclick="showLoading()">
                👤 <span>Usuários</span>
            </a>
        </li>
        <% } %>

        <% if (permissoes.contains("CLIENTE_VER")) { %>
        <li>
            <a href="<%= request.getContextPath() %>/ClienteServlet?action=listar"
               onclick="showLoading()">
                🏢 <span>Clientes</span>
            </a>
        </li>
        <% } %>

        <% if (permissoes.contains("MOTORISTA_VER")) { %>
        <li>
            <a href="<%= request.getContextPath() %>/MotoristaServlet?action=listar"
               onclick="showLoading()">
                🚚 <span>Motoristas</span>
            </a>
        </li>
        <% } %>

        <% if (permissoes.contains("VEICULO_VER")) { %>
        <li>
            <a href="<%= request.getContextPath() %>/VeiculoServlet?action=listar"
               onclick="showLoading()">
                🚗 <span>Veículos</span>
            </a>
        </li>
        <% } %>

        <li class="menu-title">OPERAÇÕES</li>

       

        <li>
            <a href="<%= request.getContextPath() %>/FreteServlet?action=listar"
               onclick="showLoading()">
                📋 <span>Fretes</span>
            </a>
        </li>

    </ul>

</div>