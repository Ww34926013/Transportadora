package com.transporte.gerente;

import com.transporte.bean.Cliente;
import com.transporte.bean.Usuario;

import com.transporte.dao.ClienteDao;
import com.transporte.dao.ClienteDaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import java.time.LocalDate;

import java.util.List;

@WebServlet("/ClienteServlet")
public class ClienteServlet extends HttpServlet {
	
	 /* =========================
     FONT - NICO STEPPAT(ALURA) - PEQUENO GAFONHOTO E NERI  
     ========================== */

    private static final long serialVersionUID = 1L;

    private ClienteDao dao;

    @Override
    public void init() {

        dao = new ClienteDaoImp();
    }

    /* =========================
       GET 
    ========================== */
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
            request.getSession(false);

        /*
         * VALIDA LOGIN
         */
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

        switch(action){

            case "novo":

                request.getRequestDispatcher(
                    "cadastroCliente.jsp"
                ).forward(request, response);

                break;

            case "editar":

                editar(request, response);

                break;

            default:

                listar(request, response);
        }
    }

    /* =========================
       POST
    ========================== */
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session =
            request.getSession(false);

        /*
         * VALIDA LOGIN
         */
        if(session == null ||
           session.getAttribute("usuarioLogado") == null){

            response.sendRedirect("login.jsp");
            return;
        }

        String action =
            request.getParameter("action");

        if("salvar".equals(action)){

            salvar(request, response);

        } else if("atualizar".equals(action)){

            atualizar(request, response);

        } else if("excluir".equals(action)){

            excluir(request, response);

        } else {

            response.sendRedirect(
                "ClienteServlet?action=listar"
            );
        }
    }

    /* =========================
       LISTAR
    ========================== */
    private void listar(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Cliente> lista =
            dao.findAll();

        request.setAttribute(
            "listaClientes",
            lista
        );

        request.getRequestDispatcher(
            "listaCliente.jsp"
        ).forward(request, response);
    }

    /* =========================
       EDITAR
    ========================== */
    private void editar(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id =
                Integer.parseInt(
                    request.getParameter("id")
                );

            Cliente c =
                dao.findById(id);

            if(c != null){

                request.setAttribute(
                    "cliente",
                    c
                );

                request.getRequestDispatcher(
                    "editarCliente.jsp"
                ).forward(request, response);

                return;
            }

        } catch(Exception e){

            e.printStackTrace();
        }

        response.sendRedirect(
            "ClienteServlet?action=listar"
        );
    }

    /* =========================
       SALVAR
    ========================== */
    private void salvar(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Cliente c = new Cliente();

            /*
             * RAZAO SOCIAL
             */
            c.setRazaoSocial(
                request.getParameter("razaoSocial")
            );

            /*
             * NOME FANTASIA
             */
            c.setNomeFantasia(
                request.getParameter("nomeFantasia")
            );

            /*
             * TIPO PESSOA
             */
            c.setTipoPessoa(
                request.getParameter("tipoPessoa")
            );

            /*
             * DOCUMENTO
             */
            String documento =
                request.getParameter("documento");

            if(documento != null){

                documento =
                    documento.replaceAll("\\D", "");
            }

            c.setDocumento(documento);

            /*
             * VALIDA DOCUMENTO DUPLICADO
             */
            if(dao.existeDocumento(documento)){

                request.setAttribute(
                    "erro",
                    "Já existe cliente com este CPF/CNPJ."
                );

                request.setAttribute(
                    "cliente",
                    c
                );

                request.getRequestDispatcher(
                    "cadastroCliente.jsp"
                ).forward(request, response);

                return;
            }

            /*
             * DATA NASCIMENTO/FUNDACAO
             */
            String data =
                request.getParameter(
                    "dataNascimentoFundacao"
                );

            if(data != null &&
               !data.trim().isEmpty()){

                c.setDataNascimentoFundacao(
                    LocalDate.parse(data)
                );
            }

            /*
             * INSCRICOES
             */
            c.setInscricaoEstadual(
                request.getParameter(
                    "inscricaoEstadual"
                )
            );

            c.setInscricaoMunicipal(
                request.getParameter(
                    "inscricaoMunicipal"
                )
            );

            /*
             * CHECKBOX
             */
            c.setIssRetidoFonte(
                request.getParameter(
                    "issRetidoFonte"
                ) != null
            );

            c.setConsumidorFinal(
                request.getParameter(
                    "consumidorFinal"
                ) != null
            );

            c.setProdutorRural(
                request.getParameter(
                    "produtorRural"
                ) != null
            );

            /*
             * TIPO CLIENTE
             */
            c.setTipoCliente(
                request.getParameter(
                    "tipoCliente"
                )
            );

            /*
             * ENDERECO
             */
            c.setCep(
                request.getParameter("cep")
            );

            c.setLogradouro(
                request.getParameter("logradouro")
            );

            c.setNumero(
                request.getParameter("numero")
            );

            c.setUf(
                request.getParameter("uf")
            );

            c.setBairro(
                request.getParameter("bairro")
            );

            c.setMunicipio(
                request.getParameter("municipio")
            );

            c.setComplemento(
                request.getParameter("complemento")
            );

            /*
             * CONTATO
             */
            c.setTelefone(
                request.getParameter("telefone")
            );

            c.setEmail(
                request.getParameter("email")
            );

            /*
             * OBSERVACAO
             */
            c.setObservacao(
                request.getParameter("observacao")
            );

            /*
             * STATUS
             */
            c.setStatus(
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

                c.setUsuarioId(
                    usuario.getId()
                );
            }

            /*
             * SALVA
             */
            dao.save(c);

            response.sendRedirect(
                "ClienteServlet?action=listar&sucesso=1"
            );

        } catch(Exception e){

            e.printStackTrace();

            request.setAttribute(
                "erro",
                "Erro ao salvar cliente."
            );

            request.getRequestDispatcher(
                "cadastroCliente.jsp"
            ).forward(request, response);
        }
    }

    /* =========================
       ATUALIZAR
    ========================== */
    private void atualizar(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id =
                Integer.parseInt(
                    request.getParameter("id")
                );

            Cliente c =
                dao.findById(id);

            if(c == null){

                response.sendRedirect(
                    "ClienteServlet?action=listar"
                );

                return;
            }

            /*
             * DOCUMENTO
             */
            String documento =
                request.getParameter("documento");

            if(documento != null){

                documento =
                    documento.replaceAll("\\D", "");
            }

            /*
             * VALIDA DUPLICIDADE
             */
            if(dao.existeDocumentoOutro(
                    documento,
                    id
               )){

                request.setAttribute(
                    "erro",
                    "Documento já cadastrado em outro cliente."
                );

                request.setAttribute(
                    "cliente",
                    c
                );

                request.getRequestDispatcher(
                    "editarCliente.jsp"
                ).forward(request, response);

                return;
            }

            /*
             * DADOS
             */
            c.setRazaoSocial(
                request.getParameter("razaoSocial")
            );

            c.setNomeFantasia(
                request.getParameter("nomeFantasia")
            );

            c.setTipoPessoa(
                request.getParameter("tipoPessoa")
            );

            c.setDocumento(documento);

            /*
             * DATA
             */
            String data =
                request.getParameter(
                    "dataNascimentoFundacao"
                );

            if(data != null &&
               !data.trim().isEmpty()){

                c.setDataNascimentoFundacao(
                    LocalDate.parse(data)
                );

            } else {

                c.setDataNascimentoFundacao(null);
            }

            /*
             * INSCRICOES
             */
            c.setInscricaoEstadual(
                request.getParameter(
                    "inscricaoEstadual"
                )
            );

            c.setInscricaoMunicipal(
                request.getParameter(
                    "inscricaoMunicipal"
                )
            );

            /*
             * CHECKBOX
             */
            c.setIssRetidoFonte(
                request.getParameter(
                    "issRetidoFonte"
                ) != null
            );

            c.setConsumidorFinal(
                request.getParameter(
                    "consumidorFinal"
                ) != null
            );

            c.setProdutorRural(
                request.getParameter(
                    "produtorRural"
                ) != null
            );

            /*
             * TIPO CLIENTE
             */
            c.setTipoCliente(
                request.getParameter(
                    "tipoCliente"
                )
            );

            /*
             * ENDERECO
             */
            c.setCep(
                request.getParameter("cep")
            );

            c.setLogradouro(
                request.getParameter("logradouro")
            );

            c.setNumero(
                request.getParameter("numero")
            );

            c.setUf(
                request.getParameter("uf")
            );

            c.setBairro(
                request.getParameter("bairro")
            );

            c.setMunicipio(
                request.getParameter("municipio")
            );

            c.setComplemento(
                request.getParameter("complemento")
            );

            /*
             * CONTATO
             */
            c.setTelefone(
                request.getParameter("telefone")
            );

            c.setEmail(
                request.getParameter("email")
            );

            /*
             * OBSERVACAO
             */
            c.setObservacao(
                request.getParameter("observacao")
            );

            /*
             * STATUS
             */
            c.setStatus(
                request.getParameter("status")
            );

            /*
             * ATUALIZA
             */
            dao.update(c);

            response.sendRedirect(
                "ClienteServlet?action=listar&sucesso=1"
            );

        } catch(Exception e){

            e.printStackTrace();

            request.setAttribute(
                "erro",
                "Erro ao atualizar cliente."
            );

            request.getRequestDispatcher(
                "editarCliente.jsp"
            ).forward(request, response);
        }
    }

    /* =========================
       EXCLUIR
    ========================== */
    private void excluir(
            HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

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
                "Cliente excluído com sucesso."
            );

        } catch(RuntimeException e){

            /*
             * REGRA NEGOCIO
             */
            response.setStatus(
                HttpServletResponse.SC_BAD_REQUEST
            );

            response.getWriter().write(
                e.getMessage()
            );

        } catch(Exception e){

            e.printStackTrace();

            response.setStatus(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR
            );

            response.getWriter().write(
                "Erro interno ao excluir cliente."
            );
        }
    }
}