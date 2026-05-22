package com.transporte.gerente;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.transporte.bean.Usuario;
import com.transporte.dao.UsuarioDao;
import com.transporte.dao.UsuarioDaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	
	 /* =========================
    FONT - NICO STEPPAT(ALURA) 
    ========================== */

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        email = (email != null) ? email.trim() : "";
        senha = (senha != null) ? senha.trim() : "";

        UsuarioDao dao = new UsuarioDaoImp();
        
        Usuario user = dao.login(email, senha);

        if (user == null) {
            response.sendRedirect("login.jsp?erro=1");
            return;
        }

        HttpSession session = request.getSession(true);

        session.setAttribute("usuarioLogado", user);
        session.setAttribute("tipoUsuario", user.getRole());

        List<String> permissoes = new ArrayList<>();

        if ("ADMIN".equalsIgnoreCase(user.getRole())) {

            permissoes.add("USUARIO_VER");
            permissoes.add("CLIENTE_VER");
            permissoes.add("MOTORISTA_VER");
            permissoes.add("VEICULO_VER");

        } else {

            permissoes.add("MOTORISTA_VER");
            permissoes.add("VEICULO_VER");
        }

        session.setAttribute("permissoes", permissoes);

        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }
}