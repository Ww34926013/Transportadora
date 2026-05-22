package com.transporte.gerente;

import com.transporte.bean.Usuario;
import com.transporte.dao.UsuarioDao;
import com.transporte.dao.UsuarioDaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/UsuarioServlet")
public class UsuarioServlet extends HttpServlet {
	
	 /* =========================
    FONT - NICO STEPPAT(ALURA) - BASE PARA TODOS OS CADASTRODOSISTEMA 
    ========================== */

    private static final long serialVersionUID = 1L;
    private UsuarioDao dao;

    @Override
    public void init() {
        dao = new UsuarioDaoImp();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuarioLogado") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) action = "listar";

        switch (action) {
            case "novo":
                request.getRequestDispatcher("cadastroUsuario.jsp").forward(request, response);
                break;
            case "editar":
                editar(request, response);
                break;
            default:
                listar(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("usuarioLogado") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        switch (action) {
            case "salvar":
                salvar(request, response);
                break;
            case "atualizar":
                atualizar(request, response);
                break;
            case "excluir":
                excluir(request, response);
                break;
            default:
                response.sendRedirect("UsuarioServlet?action=listar");
                break;
        }
    }

    private void listar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Usuario> lista = dao.findAll();
        request.setAttribute("listaUsuarios", lista);
        request.getRequestDispatcher("listaUsuario.jsp").forward(request, response);
    }

    private void editar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Usuario usuario = dao.findById(id);
            if (usuario != null) {
                request.setAttribute("usuario", usuario);
                request.getRequestDispatcher("editarUsuario.jsp").forward(request, response);
                return;
            }
        } catch (Exception e) { /* erro de parse */ }
        response.sendRedirect("UsuarioServlet?action=listar");
    }

    private void salvar(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Usuario u = new Usuario();
        u.setNome(request.getParameter("nome"));
        u.setEmail(request.getParameter("email"));
        u.setPais(request.getParameter("pais"));
        u.setPassword(request.getParameter("senha"));
        u.setRole(request.getParameter("role")); // Captura do JSP

        dao.save(u);
        response.sendRedirect("UsuarioServlet?action=listar&sucesso=1");
    }

    private void atualizar(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Usuario u = dao.findById(id);
            if (u != null) {
                u.setNome(request.getParameter("nome"));
                u.setEmail(request.getParameter("email"));
                u.setPais(request.getParameter("pais"));
                u.setRole(request.getParameter("role"));
                
                String senha = request.getParameter("senha");
                if (senha != null && !senha.isEmpty()) u.setPassword(senha);
                
                dao.update(u);
            }
        } catch (Exception e) { }
        response.sendRedirect("UsuarioServlet?action=listar");
    }

    private void excluir(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Usuario logado = (Usuario) request.getSession().getAttribute("usuarioLogado");
        if (!"ADMIN".equals(logado.getRole())) {
            response.sendRedirect("UsuarioServlet?action=listar&erro=sem_permissao");
            return;
        }
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.delete(id);
        } catch (Exception e) { }
        response.sendRedirect("UsuarioServlet?action=listar");
    }
}