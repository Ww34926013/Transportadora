package com.transporte.gerente;

import com.transporte.bean.Frete;
import com.transporte.bean.Usuario;

import com.transporte.bo.FreteBo;

import com.transporte.dao.ClienteDao;
import com.transporte.dao.ClienteDaoImp;

import com.transporte.dao.FreteDao;

import com.transporte.dao.MotoristaDao;
import com.transporte.dao.MotoristaDaoImp;

import com.transporte.dao.VeiculoDao;
import com.transporte.dao.VeiculoDaoImp;

import com.transporte.dao.freteDaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import java.math.BigDecimal;

import java.time.LocalDate;
import java.time.LocalDateTime;

@WebServlet("/FreteServlet")
public class FreteServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    
    /* =========================
    FONT - NICO STEPPAT(ALURA) - PEQUENO GAFONHOTO E NERI  
    ========================== */

    private FreteDao dao;

    private FreteBo bo;

    @Override
    public void init() {

        dao = new freteDaoImp();

        bo = new FreteBo();
    }

    /* =========================
       GET
    ========================== */

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
            request.getSession(false);

        if (session == null ||
            session.getAttribute("usuarioLogado") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        String action =
            request.getParameter("action");

        if (action == null) {

            action = "listar";
        }

        switch (action) {

            case "novo":
                novo(request, response);
                break;

            case "editar":
                editar(request, response);
                break;

            case "detalhes":
                detalhes(request, response);
                break;

            default:
                listar(request, response);
        }
    }

    /* =========================
       POST
    ========================== */

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session =
            request.getSession(false);

        if (session == null ||
            session.getAttribute("usuarioLogado") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        String action =
            request.getParameter("action");

        if ("salvar".equals(action)) {

            salvar(request, response);

        } else if ("atualizar".equals(action)) {

            atualizar(request, response);

        } else if ("excluir".equals(action)) {

            excluir(request, response);

        } else {

            response.sendRedirect(
                "FreteServlet?action=listar"
            );
        }
    }

    /* =========================
       NOVO
    ========================== */

    private void novo(HttpServletRequest request,
                      HttpServletResponse response)
            throws ServletException, IOException {

        try {

            carregarCombos(request);

            request.getRequestDispatcher(
                "cadastroFrete.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                "erro",
                "Erro ao carregar cadastro."
            );

            request.getRequestDispatcher(
                "listaFrete.jsp"
            ).forward(request, response);
        }
    }

    /* =========================
       LISTAR
    ========================== */

    private void listar(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
            "listaFretes",
            dao.findAll()
        );

        request.getRequestDispatcher(
            "listaFrete.jsp"
        ).forward(request, response);
    }

    /* =========================
       SALVAR
    ========================== */

    private void salvar(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Frete f =
                montarFrete(request);

            f.setDataEmissao(
                LocalDateTime.now()
            );

            /* =========================
               BO
            ========================== */

            bo.processarFrete(f);

            dao.save(f);

            response.sendRedirect(
                "FreteServlet?action=listar&sucesso=1"
            );

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                "erro",
                e.getMessage()
            );

            carregarCombos(request);

            request.getRequestDispatcher(
                "cadastroFrete.jsp"
            ).forward(request, response);
        }
    }

    /* =========================
       ATUALIZAR
    ========================== */

    private void atualizar(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Frete f =
                montarFrete(request);

            f.setId(
                Integer.parseInt(
                    request.getParameter("id")
                )
            );

            Frete banco =
                dao.findById(f.getId());

            /* =========================
               MANTER DADOS
            ========================== */

            f.setNumeroFrete(
                banco.getNumeroFrete()
            );

            f.setDataEmissao(
                banco.getDataEmissao()
            );

            /* =========================
               BO
            ========================== */

            bo.processarFrete(f);

            dao.update(f);

            response.sendRedirect(
                "FreteServlet?action=listar&editado=1"
            );

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                "erro",
                e.getMessage()
            );

            editar(request, response);
        }
    }

    /* =========================
       DETALHES
    ========================== */

    private void detalhes(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id =
                Integer.parseInt(
                    request.getParameter("id")
                );

            Frete frete =
                dao.findById(id);

            request.setAttribute(
                "frete",
                frete
            );

            request.getRequestDispatcher(
                "detalheFrete.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                "FreteServlet?action=listar"
            );
        }
    }

    /* =========================
       EDITAR
    ========================== */

    private void editar(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id =
                Integer.parseInt(
                    request.getParameter("id")
                );

            Frete f =
                dao.findById(id);

            request.setAttribute(
                "frete",
                f
            );

            carregarCombos(request);

            request.getRequestDispatcher(
                "editarFrete.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                "FreteServlet?action=listar"
            );
        }
    }

    /* =========================
       EXCLUIR
    ========================== */

    private void excluir(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        try {

            int id =
                Integer.parseInt(
                    request.getParameter("id")
                );

            dao.delete(id);

            response.setStatus(
                HttpServletResponse.SC_OK
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.setStatus(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR
            );
        }
    }

    /* =========================
       MONTAR FRETE
    ========================== */

    private Frete montarFrete(
            HttpServletRequest request) {

        Frete f = new Frete();

        /* =========================
           IDS
        ========================== */

        f.setRemetenteId(

            Integer.parseInt(
                request.getParameter(
                    "remetenteId"
                )
            )
        );

        f.setDestinatarioId(

            Integer.parseInt(
                request.getParameter(
                    "destinatarioId"
                )
            )
        );

        f.setMotoristaId(

            Integer.parseInt(
                request.getParameter(
                    "motoristaId"
                )
            )
        );

        f.setVeiculoId(

            Integer.parseInt(
                request.getParameter(
                    "veiculoId"
                )
            )
        );

        Usuario u =
            (Usuario) request
            .getSession()
            .getAttribute(
                "usuarioLogado"
            );

        f.setUsuarioId(
            u.getId()
        );

        /* =========================
           ORIGEM
        ========================== */

        f.setOrigemMunicipio(
            request.getParameter(
                "origemMunicipio"
            )
        );

        f.setOrigemUf(
            request.getParameter(
                "origemUf"
            )
        );

        /* =========================
           DESTINO
        ========================== */

        f.setDestinoMunicipio(
            request.getParameter(
                "destinoMunicipio"
            )
        );

        f.setDestinoUf(
            request.getParameter(
                "destinoUf"
            )
        );

        /* =========================
           CARGA
        ========================== */

        f.setNaturezaCarga(
            request.getParameter(
                "naturezaCarga"
            )
        );

        f.setPesoBrutoKg(

            new BigDecimal(
                request.getParameter(
                    "pesoBrutoKg"
                )
            )
        );

        f.setVolumes(

            Integer.parseInt(
                request.getParameter(
                    "volumes"
                )
            )
        );

        /* =========================
           FINANCEIRO
        ========================== */

        f.setValorFreteBruto(

            new BigDecimal(
                request.getParameter(
                    "valorFreteBruto"
                )
            )
        );

        String icms =
            request.getParameter(
                "icmsAliquota"
            );

        if (icms != null &&
            !icms.trim().isEmpty()) {

            f.setIcmsAliquota(
                new BigDecimal(icms)
            );

        } else {

            f.setIcmsAliquota(
                BigDecimal.ZERO
            );
        }

        /* =========================
           DATAS
        ========================== */

        String dataPrevista =
            request.getParameter(
                "dataPrevistaEntrega"
            );

        if (dataPrevista != null &&
            !dataPrevista.isEmpty()) {

            f.setDataPrevistaEntrega(
                LocalDate.parse(
                    dataPrevista
                )
            );
        }

        String dataEntrega =
            request.getParameter(
                "dataEntregaReal"
            );

        if (dataEntrega != null &&
            !dataEntrega.isEmpty()) {

            if (dataEntrega.length() == 16) {

                dataEntrega =
                    dataEntrega + ":00";
            }

            f.setDataEntregaReal(
                LocalDateTime.parse(
                    dataEntrega
                )
            );
        }

        return f;
    }

    /* =========================
       CARREGAR COMBOS
    ========================== */

    private void carregarCombos(
            HttpServletRequest request) {

        try {

            ClienteDao clienteDao =
                new ClienteDaoImp();

            MotoristaDao motoristaDao =
                new MotoristaDaoImp();

            VeiculoDao veiculoDao =
                new VeiculoDaoImp();

            request.setAttribute(
                "listaRemetentes",
                clienteDao.findRemetentes()
            );

            request.setAttribute(
                "listaDestinatarios",
                clienteDao.findDestinatarios()
            );

            request.setAttribute(
                "listaMotoristas",
                motoristaDao.findAll()
            );

            request.setAttribute(
                "listaVeiculos",
                veiculoDao.findAll()
            );

        } catch (Exception e) {

            e.printStackTrace();
        }
    }
}