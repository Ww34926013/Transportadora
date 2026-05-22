package com.transporte.gerente;

import com.transporte.bean.Usuario;
import com.transporte.bean.Veiculo;
import com.transporte.dao.VeiculoDao;
import com.transporte.dao.VeiculoDaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/VeiculoServlet")
public class VeiculoServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    
    /* =========================
    FONT - NICO STEPPAT(ALURA)  
    ========================== */

    private VeiculoDao dao;

    @Override
    public void init() {

        dao = new VeiculoDaoImp();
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
                "cadastroVeiculo.jsp"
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
                "VeiculoServlet?action=listar"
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

        List<Veiculo> lista =
            dao.findAll();

        request.setAttribute(
            "listaVeiculos",
            lista
        );

        request.getRequestDispatcher(
            "listaVeiculo.jsp"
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

            Veiculo veiculo =
                dao.findById(id);

            if(veiculo != null){

                request.setAttribute(
                    "veiculo",
                    veiculo
                );

                request.getRequestDispatcher(
                    "editarVeiculo.jsp"
                ).forward(request, response);

                return;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        response.sendRedirect(
            "VeiculoServlet?action=listar"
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

            Veiculo v = new Veiculo();

            /*
             * PLACA
             */
            String placa =
                request.getParameter("placa");

            if(placa != null){

                placa =
                    placa.trim().toUpperCase();

                v.setPlaca(placa);
            }

            /*
             * VALIDA DUPLICIDADE
             */
            if(dao.existePlaca(v.getPlaca())){

                request.setAttribute(
                    "erro",
                    "Já existe um veículo cadastrado com esta placa."
                );

                request.getRequestDispatcher(
                    "cadastroVeiculo.jsp"
                ).forward(request, response);

                return;
            }

            /*
             * TIPO
             */
            v.setTipo(
                request.getParameter("tipo")
            );

            /*
             * RNTRC
             */
            v.setRntrc(
                request.getParameter("rntrc")
            );

            /*
             * ANO
             */
            String ano =
                request.getParameter("anoFabricacao");

            if(ano != null &&
               !ano.trim().isEmpty()){

                v.setAnoFabricacao(
                    Integer.parseInt(ano)
                );
            }

            /*
             * TARA
             */
            String tara =
                request.getParameter("taraKg");

            if(tara != null &&
               !tara.trim().isEmpty()){

                v.setTaraKg(
                    new BigDecimal(tara)
                );
            }

            /*
             * CAPACIDADE
             */
            String capacidade =
                request.getParameter("capacidadeKg");

            if(capacidade != null &&
               !capacidade.trim().isEmpty()){

                v.setCapacidadeKg(
                    new BigDecimal(capacidade)
                );
            }

            /*
             * VOLUME
             */
            String volume =
                request.getParameter("volumeM3");

            if(volume != null &&
               !volume.trim().isEmpty()){

                v.setVolumeM3(
                    new BigDecimal(volume)
                );
            }

            /*
             * STATUS
             */
            v.setStatus(
                request.getParameter("status")
            );

            /*
             * USUARIO
             */
            Usuario usuario =
                (Usuario) request
                .getSession()
                .getAttribute("usuarioLogado");

            if(usuario != null){

                v.setUsuarioId(
                    usuario.getId()
                );
            }

            dao.save(v);

            response.sendRedirect(
                "VeiculoServlet?action=listar&sucesso=1"
            );

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                "erro",
                "Erro ao salvar veículo."
            );

            request.getRequestDispatcher(
                "cadastroVeiculo.jsp"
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

            Veiculo v =
                dao.findById(id);

            if(v != null){

                String placa =
                    request.getParameter("placa")
                        .trim()
                        .toUpperCase();

                /*
                 * VALIDA DUPLICIDADE
                 */
                if(dao.existePlacaOutra(placa, id)){

                    request.setAttribute(
                        "erro",
                        "Já existe outro veículo com esta placa."
                    );

                    v.setPlaca(placa);

                    request.setAttribute(
                        "veiculo",
                        v
                    );

                    request.getRequestDispatcher(
                        "editarVeiculo.jsp"
                    ).forward(request, response);

                    return;
                }

                v.setPlaca(placa);

                v.setTipo(
                    request.getParameter("tipo")
                );

                v.setRntrc(
                    request.getParameter("rntrc")
                );

                /*
                 * ANO
                 */
                String ano =
                    request.getParameter("anoFabricacao");

                if(ano != null &&
                   !ano.trim().isEmpty()){

                    v.setAnoFabricacao(
                        Integer.parseInt(ano)
                    );

                } else {

                    v.setAnoFabricacao(null);
                }

                /*
                 * TARA
                 */
                String tara =
                    request.getParameter("taraKg");

                if(tara != null &&
                   !tara.trim().isEmpty()){

                    v.setTaraKg(
                        new BigDecimal(tara)
                    );

                } else {

                    v.setTaraKg(null);
                }

                /*
                 * CAPACIDADE
                 */
                String capacidade =
                    request.getParameter("capacidadeKg");

                if(capacidade != null &&
                   !capacidade.trim().isEmpty()){

                    v.setCapacidadeKg(
                        new BigDecimal(capacidade)
                    );

                } else {

                    v.setCapacidadeKg(null);
                }

                /*
                 * VOLUME
                 */
                String volume =
                    request.getParameter("volumeM3");

                if(volume != null &&
                   !volume.trim().isEmpty()){

                    v.setVolumeM3(
                        new BigDecimal(volume)
                    );

                } else {

                    v.setVolumeM3(null);
                }

                /*
                 * STATUS
                 */
                v.setStatus(
                    request.getParameter("status")
                );

                dao.update(v);
            }

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute(
                "erro",
                "Erro ao atualizar veículo."
            );

            request.getRequestDispatcher(
                "editarVeiculo.jsp"
            ).forward(request, response);

            return;
        }

        response.sendRedirect(
            "VeiculoServlet?action=listar"
        );
    }

    /*
     * EXCLUIR
     */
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
                "Veículo excluído com sucesso."
            );

        } catch (RuntimeException e) {

            /*
             * REGRA DE NEGOCIO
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
                "Erro interno ao excluir veículo."
            );
        }
    }
}