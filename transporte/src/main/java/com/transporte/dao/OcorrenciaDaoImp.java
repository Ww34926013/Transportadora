

package com.transporte.dao;

import com.transporte.bean.Ocorrencia;
import com.transporte.util.ConnectionFactory;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;

import java.util.ArrayList;
import java.util.List;

public class OcorrenciaDaoImp implements OcorrenciaDao {
	
	 /* =========================
    FONT - NICO STEPPAT(ALURA) - PEQUENO GAFONHOTO E NERI  
    ========================== */

    /* =========================================================
       SALVAR
    ========================================================= */

    @Override
    public void save(Ocorrencia o) {

        String sql =

            "INSERT INTO ocorrencia_frete ("

            + "frete_id, "

            + "tipo_ocorrencia, "

            + "data_hora, "

            + "municipio, "

            + "uf, "

            + "descricao, "

            + "nome_recebedor, "

            + "documento_recebedor"

            + ") VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (

            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)

        ) {

            ps.setInt(
                1,
                o.getFreteId()
            );

            ps.setString(
                2,
                o.getTipoOcorrencia()
            );

            ps.setTimestamp(
                3,
                Timestamp.valueOf(
                    o.getDataHora()
                )
            );

            ps.setString(
                4,
                o.getMunicipio()
            );

            ps.setString(
                5,
                o.getUf()
            );

            ps.setString(
                6,
                o.getDescricao()
            );

            ps.setString(
                7,
                o.getNomeRecebedor()
            );

            ps.setString(
                8,
                o.getDocumentoRecebedor()
            );

            ps.executeUpdate();

        } catch (Exception e) {

            throw new RuntimeException(
                "Erro ao salvar ocorrência."
            );
        }
    }

    /* =========================================================
       LISTAR POR FRETE
    ========================================================= */

    @Override
    public List<Ocorrencia> listarPorFrete(int freteId) {

        List<Ocorrencia> lista =
            new ArrayList<>();

        String sql =

            "SELECT * "

            + "FROM ocorrencia_frete "

            + "WHERE frete_id=? "

            + "ORDER BY data_hora ASC";

        try (

            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)

        ) {

            ps.setInt(1, freteId);

            ResultSet rs =
                ps.executeQuery();

            while(rs.next()) {

                lista.add(map(rs));
            }

        } catch (Exception e) {

            throw new RuntimeException(
                "Erro ao listar ocorrências."
            );
        }

        return lista;
    }

    /* =========================================================
       BUSCAR POR ID
    ========================================================= */

    @Override
    public Ocorrencia findById(int id) {

        String sql =

            "SELECT * "

            + "FROM ocorrencia_frete "

            + "WHERE id=?";

        try (

            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)

        ) {

            ps.setInt(1, id);

            ResultSet rs =
                ps.executeQuery();

            if(rs.next()) {

                return map(rs);
            }

        } catch (Exception e) {

            throw new RuntimeException(
                "Erro ao buscar ocorrência."
            );
        }

        return null;
    }

    /* =========================================================
       EXCLUIR
    ========================================================= */

    @Override
    public void delete(int id) {

        String sql =

            "DELETE FROM ocorrencia_frete "

            + "WHERE id=?";

        try (

            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)

        ) {

            ps.setInt(1, id);

            ps.executeUpdate();

        } catch (Exception e) {

            throw new RuntimeException(
                "Erro ao excluir ocorrência."
            );
        }
    }

    /* =========================================================
       MAP
    ========================================================= */

    private Ocorrencia map(ResultSet rs)
            throws Exception {

        Ocorrencia o =
            new Ocorrencia();

        o.setId(
            rs.getInt("id")
        );

        o.setFreteId(
            rs.getInt("frete_id")
        );

        o.setTipoOcorrencia(
            rs.getString("tipo_ocorrencia")
        );

        Timestamp ts =
            rs.getTimestamp("data_hora");

        if(ts != null){

            o.setDataHora(
                ts.toLocalDateTime()
            );
        }

        o.setMunicipio(
            rs.getString("municipio")
        );

        o.setUf(
            rs.getString("uf")
        );

        o.setDescricao(
            rs.getString("descricao")
        );

        o.setNomeRecebedor(
            rs.getString("nome_recebedor")
        );

        o.setDocumentoRecebedor(
            rs.getString("documento_recebedor")
        );

        return o;
    }
}