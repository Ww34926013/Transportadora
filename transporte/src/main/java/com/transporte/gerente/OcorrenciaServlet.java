package com.transporte.gerente;

import com.transporte.bean.Frete;
import com.transporte.bean.Ocorrencia;

import com.transporte.bo.OcorrenciaBo;

import com.transporte.dao.FreteDao;
import com.transporte.dao.OcorrenciaDao;

import com.transporte.dao.OcorrenciaDaoImp;
import com.transporte.dao.freteDaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

import java.time.LocalDateTime;

@WebServlet("/OcorrenciaServlet")
public class OcorrenciaServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    /* =========================
    FONT - NICO STEPPAT(ALURA) - PEQUENO GAFONHOTO E NERI  
    ========================== */

    private OcorrenciaDao dao;

    private FreteDao freteDao;

    private OcorrenciaBo bo;

    @Override
    public void init() {

        dao = new OcorrenciaDaoImp();

        freteDao = new freteDaoImp();

        bo = new OcorrenciaBo();
    }

    /* =========================================================
       GET
    ========================================================= */

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action =
            request.getParameter("action");

        if (action == null) {

            action = "listar";
        }

        switch (action) {

            case "novo":

                novo(request, response);

                break;

            case "listar":

            default:

                listar(request, response);

                break;
        }
    }

    /* =========================================================
       POST
    ========================================================= */

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action =
            request.getParameter("action");

        if ("salvar".equals(action)) {

            salvar(request, response);

        } else if ("excluir".equals(action)) {

            excluir(request, response);

        } else {

            response.sendRedirect(
                "FreteServlet?action=listar"
            );
        }
    }

    /* =========================================================
       NOVO
    ========================================================= */

    private void novo(HttpServletRequest request,
                      HttpServletResponse response)
            throws IOException {

        String freteIdParam =
            request.getParameter("freteId");

        if (freteIdParam == null ||
            freteIdParam.isEmpty()) {

            response.sendRedirect(
                "FreteServlet?action=listar"
            );

            return;
        }

        int freteId =
            Integer.parseInt(freteIdParam);

        request.setAttribute(
            "freteId",
            freteId
        );

        try {

            request.getRequestDispatcher(
                "cadastroOcorrencia.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            throw new RuntimeException(e);
        }
    }

    /* =========================================================
       LISTAR
    ========================================================= */

    private void listar(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String freteIdParam =
                request.getParameter("freteId");

            if (freteIdParam == null ||
                freteIdParam.isEmpty()) {

                response.sendRedirect(
                    "FreteServlet?action=listar"
                );

                return;
            }

            int freteId =
                Integer.parseInt(freteIdParam);

            request.setAttribute(
                "freteId",
                freteId
            );

            request.setAttribute(
                "listaOcorrencias",
                dao.listarPorFrete(freteId)
            );

            request.getRequestDispatcher(
                "listaOcorrencia.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                "FreteServlet?action=listar"
            );
        }
    }

    /* =========================================================
       SALVAR
    ========================================================= */

    private void salvar(HttpServletRequest request,
                        HttpServletResponse response)
            throws IOException {

        try {

            Ocorrencia o =
                montarOcorrencia(request);

            bo.validar(o);

            dao.save(o);

            /* =========================================================
               ALTERAR STATUS DO FRETE
            ========================================================= */

            if ("Entrega Realizada".equals(
                    o.getTipoOcorrencia())) {

                Frete frete =
                    freteDao.findById(
                        o.getFreteId()
                    );

                if (frete != null) {

                    frete.setStatus(
                        "Entregue"
                    );

                    frete.setDataEntregaReal(
                        o.getDataHora()
                    );

                    freteDao.update(frete);
                }
            }

            response.sendRedirect(

                "OcorrenciaServlet?action=listar&freteId="

                + o.getFreteId()

                + "&sucesso=1"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(

                "OcorrenciaServlet?action=novo&freteId="

                + request.getParameter("freteId")

                + "&erro=1"
            );
        }
    }

    /* =========================================================
       EXCLUIR
    ========================================================= */

    private void excluir(HttpServletRequest request,
                         HttpServletResponse response)
            throws IOException {

        try {

            int id =
                Integer.parseInt(
                    request.getParameter("id")
                );

            int freteId =
                Integer.parseInt(
                    request.getParameter("freteId")
                );

            dao.delete(id);

            response.sendRedirect(

                "OcorrenciaServlet?action=listar&freteId="

                + freteId
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                "FreteServlet?action=listar"
            );
        }
    }

    /* =========================================================
       MONTAR OCORRÊNCIA
    ========================================================= */

    private Ocorrencia montarOcorrencia(
            HttpServletRequest request) {

        Ocorrencia o =
            new Ocorrencia();

        o.setFreteId(

            Integer.parseInt(
                request.getParameter(
                    "freteId"
                )
            )
        );

        o.setTipoOcorrencia(

            request.getParameter(
                "tipoOcorrencia"
            )
        );

        String dataHora =
            request.getParameter(
                "dataHora"
            );

        if (dataHora != null &&
            dataHora.length() == 16) {

            dataHora += ":00";
        }

        o.setDataHora(
            LocalDateTime.parse(dataHora)
        );

        o.setMunicipio(

            request.getParameter(
                "municipio"
            )
        );

        o.setUf(

            request.getParameter(
                "uf"
            )
        );

        o.setDescricao(

            request.getParameter(
                "descricao"
            )
        );

        o.setNomeRecebedor(

            request.getParameter(
                "nomeRecebedor"
            )
        );

        o.setDocumentoRecebedor(

            request.getParameter(
                "documentoRecebedor"
            )
        );

        return o;
    }
}