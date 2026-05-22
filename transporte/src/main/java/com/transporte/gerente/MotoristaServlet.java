package com.transporte.gerente;

import com.transporte.bean.Motorista;
import com.transporte.bean.Usuario;
import com.transporte.dao.MotoristaDao;
import com.transporte.dao.MotoristaDaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/MotoristaServlet")
public class MotoristaServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    
    /* =========================
    FONT - NICO STEPPAT(ALURA) - PEQUENO GAFONHOTO E NERI  
    ========================== */

    private MotoristaDao dao;

    @Override
    public void init() {

        dao = new MotoristaDaoImp();
    }

    /*
     * GET
     */
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
            request.getSession(false);

        if(session == null ||
           session.getAttribute("usuarioLogado") == null){

            response.sendRedirect("login.jsp");
            return;
        }

        String action =
            request.getParameter("action");

        if(action == null){

            action = "listar";
        }

        if(action.equals("novo")){

            request.getRequestDispatcher(
                "cadastroMotorista.jsp"
            ).forward(request, response);

        } else if(action.equals("editar")){

            editar(request, response);

        } else {

            listar(request, response);
        }
    }

    /*
     * POST
     */
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session =
            request.getSession(false);

        if(session == null ||
           session.getAttribute("usuarioLogado") == null){

            response.sendRedirect("login.jsp");
            return;
        }

        String action =
            request.getParameter("action");

        if(action.equals("salvar")){

            salvar(request, response);

        } else if(action.equals("atualizar")){

            atualizar(request, response);

        } else if(action.equals("excluir")){

            excluir(request, response);

        } else {

            response.sendRedirect(
                "MotoristaServlet?action=listar"
            );
        }
    }

    /*
     * LISTAR
     */
    private void listar(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Motorista> lista =
            dao.findAll();

        request.setAttribute(
            "listaMotoristas",
            lista
        );

        request.getRequestDispatcher(
            "listaMotorista.jsp"
        ).forward(request, response);
    }

    /*
     * EDITAR
     */
    private void editar(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id =
                Integer.parseInt(
                    request.getParameter("id")
                );

            Motorista motorista =
                dao.findById(id);

            if(motorista != null){

                request.setAttribute(
                    "motorista",
                    motorista
                );

                request.getRequestDispatcher(
                    "editarMotorista.jsp"
                ).forward(request, response);

                return;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        response.sendRedirect(
            "MotoristaServlet?action=listar"
        );
    }

    /*
     * SALVAR
     */
    private void salvar(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Motorista m = new Motorista();

            /*
             * NOME
             */
            m.setNome(
                request.getParameter("nome")
            );

            /*
             * CPF
             */
            String cpf =
                request.getParameter("cpf");

            if(cpf != null){

                cpf =
                    cpf.replace(".", "")
                       .replace("-", "")
                       .trim();

                m.setCpf(cpf);
            }

            /*
             * VALIDA CPF DUPLICADO
             */
            if(dao.existeCpf(m.getCpf())){

                request.setAttribute(
                    "erro",
                    "Já existe motorista com este CPF."
                );

                request.getRequestDispatcher(
                    "cadastroMotorista.jsp"
                ).forward(request, response);

                return;
            }

            /*
             * TELEFONE
             */
            m.setTelefone(
                request.getParameter("telefone")
            );

            /*
             * DATA NASCIMENTO
             */
            String nascimento =
                request.getParameter("dataNascimento");

            if(nascimento != null &&
               !nascimento.trim().isEmpty()){

                m.setDataNascimento(
                    LocalDate.parse(nascimento)
                );
            }

            /*
             * CNH
             */
            String cnh =
                request.getParameter("cnhNumero");

            if(cnh != null){

                cnh =
                    cnh.trim().toUpperCase();

                m.setCnhNumero(cnh);
            }

            /*
             * VALIDA CNH DUPLICADA
             */
            if(dao.existeCnh(m.getCnhNumero())){

                request.setAttribute(
                    "erro",
                    "Já existe motorista com esta CNH."
                );

                request.getRequestDispatcher(
                    "cadastroMotorista.jsp"
                ).forward(request, response);

                return;
            }

            /*
             * CATEGORIA CNH
             */
            m.setCnhCategoria(
                request.getParameter("cnhCategoria")
            );

            /*
             * VALIDADE CNH
             */
            String validade =
                request.getParameter("cnhValidade");

            if(validade != null &&
               !validade.trim().isEmpty()){

                m.setCnhValidade(
                    LocalDate.parse(validade)
                );
            }

            /*
             * TIPO VINCULO
             */
            m.setTipoVinculo(
                request.getParameter("tipoVinculo")
            );

            /*
             * STATUS
             */
            m.setStatus(
                request.getParameter("status")
            );

            /*
             * USUARIO LOGADO
             */
            Usuario usuario =
                (Usuario) request
                .getSession()
                .getAttribute("usuarioLogado");

            if(usuario != null){

                m.setUsuarioId(
                    usuario.getId()
                );
            }

            dao.save(m);

            response.sendRedirect(
                "MotoristaServlet?action=listar&sucesso=1"
            );

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                "erro",
                "Erro ao salvar motorista."
            );

            request.getRequestDispatcher(
                "cadastroMotorista.jsp"
            ).forward(request, response);
        }
    }

    /*
     * ATUALIZAR
     */
    private void atualizar(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException, ServletException {

        try {

            int id =
                Integer.parseInt(
                    request.getParameter("id")
                );

            Motorista m =
                dao.findById(id);

            if(m != null){

                /*
                 * CPF
                 */
                String cpf =
                    request.getParameter("cpf")
                        .replace(".", "")
                        .replace("-", "")
                        .trim();

                /*
                 * VALIDA CPF DUPLICADO
                 */
                if(dao.existeCpfOutro(cpf, id)){

                    request.setAttribute(
                        "erro",
                        "Já existe outro motorista com este CPF."
                    );

                    request.setAttribute(
                        "motorista",
                        m
                    );

                    request.getRequestDispatcher(
                        "editarMotorista.jsp"
                    ).forward(request, response);

                    return;
                }

                /*
                 * CNH
                 */
                String cnh =
                    request.getParameter("cnhNumero")
                        .trim()
                        .toUpperCase();

                /*
                 * VALIDA CNH DUPLICADA
                 */
                if(dao.existeCnhOutro(cnh, id)){

                    request.setAttribute(
                        "erro",
                        "Já existe outro motorista com esta CNH."
                    );

                    request.setAttribute(
                        "motorista",
                        m
                    );

                    request.getRequestDispatcher(
                        "editarMotorista.jsp"
                    ).forward(request, response);

                    return;
                }

                /*
                 * NOME
                 */
                m.setNome(
                    request.getParameter("nome")
                );

                /*
                 * CPF
                 */
                m.setCpf(cpf);

                /*
                 * TELEFONE
                 */
                m.setTelefone(
                    request.getParameter("telefone")
                );

                /*
                 * DATA NASCIMENTO
                 */
                String nascimento =
                    request.getParameter("dataNascimento");

                if(nascimento != null &&
                   !nascimento.trim().isEmpty()){

                    m.setDataNascimento(
                        LocalDate.parse(nascimento)
                    );

                } else {

                    m.setDataNascimento(null);
                }

                /*
                 * CNH
                 */
                m.setCnhNumero(cnh);

                /*
                 * CATEGORIA
                 */
                m.setCnhCategoria(
                    request.getParameter("cnhCategoria")
                );

                /*
                 * VALIDADE
                 */
                String validade =
                    request.getParameter("cnhValidade");

                if(validade != null &&
                   !validade.trim().isEmpty()){

                    m.setCnhValidade(
                        LocalDate.parse(validade)
                    );

                } else {

                    m.setCnhValidade(null);
                }

                /*
                 * VINCULO
                 */
                m.setTipoVinculo(
                    request.getParameter("tipoVinculo")
                );

                /*
                 * STATUS
                 */
                m.setStatus(
                    request.getParameter("status")
                );

                dao.update(m);
            }

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                "erro",
                "Erro ao atualizar motorista."
            );

            request.getRequestDispatcher(
                "editarMotorista.jsp"
            ).forward(request, response);

            return;
        }

        response.sendRedirect(
            "MotoristaServlet?action=listar"
        );
    }

    /*
     * EXCLUIR
     */
    private void excluir(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        /*
         * RESPOSTA AJAX
         */
        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");

        try {

            int id =
                Integer.parseInt(
                    request.getParameter("id")
                );

            /*
             * EXCLUI
             */
            dao.delete(id);

            /*
             * SUCESSO
             */
            response.setStatus(
                HttpServletResponse.SC_OK
            );

            response.getWriter().write(
                "Motorista excluído com sucesso."
            );

        } catch (RuntimeException e) {

            /*
             * REGRA DE NEGÓCIO
             */
            response.setStatus(
                HttpServletResponse.SC_BAD_REQUEST
            );

            response.getWriter().write(
                e.getMessage()
            );

        } catch (Exception e) {

            /*
             * ERRO INTERNO
             */
            e.printStackTrace();

            response.setStatus(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR
            );

            response.getWriter().write(
                "Erro interno ao excluir motorista."
            );
        }
    }
}