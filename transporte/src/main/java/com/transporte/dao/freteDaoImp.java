package com.transporte.dao;

import com.transporte.bean.Frete;

/* =========================
FONT - NICO STEPPAT(ALURA) - PEQUENO GAFONHOTO E NERI  
========================== */

import com.transporte.util.ConnectionFactory;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class freteDaoImp implements FreteDao {

    /* =========================
       SAVE 
    ========================== */

    @Override
    public void save(Frete f) {

        String sql =
            "INSERT INTO frete (" +
            "numero_frete, remetente_id, destinatario_id, motorista_id, veiculo_id, usuario_id, " +
            "origem_municipio, origem_uf, destino_municipio, destino_uf, " +
            "natureza_carga, peso_bruto_kg, volumes, " +
            "valor_frete_bruto, icms_aliquota, " +
            "data_prevista_entrega, data_entrega_real, status" +
            ") VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";

        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, f.getNumeroFrete());

            ps.setInt(2, f.getRemetenteId());
            ps.setInt(3, f.getDestinatarioId());
            ps.setInt(4, f.getMotoristaId());
            ps.setInt(5, f.getVeiculoId());
            ps.setInt(6, f.getUsuarioId());

            ps.setString(7, f.getOrigemMunicipio());
            ps.setString(8, f.getOrigemUf());
            ps.setString(9, f.getDestinoMunicipio());
            ps.setString(10, f.getDestinoUf());

            ps.setString(11, f.getNaturezaCarga());

            ps.setBigDecimal(12, f.getPesoBrutoKg());
            ps.setInt(13, f.getVolumes());

            ps.setBigDecimal(14, f.getValorFreteBruto());
            ps.setBigDecimal(15, f.getIcmsAliquota());

            /* DATA PREVISTA */
            if (f.getDataPrevistaEntrega() != null) {
                ps.setDate(16, Date.valueOf(f.getDataPrevistaEntrega()));
            } else {
                ps.setNull(16, Types.DATE);
            }

            /* DATA REAL */
            if (f.getDataEntregaReal() != null) {
                ps.setTimestamp(17, Timestamp.valueOf(f.getDataEntregaReal()));
            } else {
                ps.setNull(17, Types.TIMESTAMP);
            }

            ps.setString(18, f.getStatus());

            ps.executeUpdate();

        } catch (Exception e) {
            throw new RuntimeException("Erro ao salvar frete", e);
        }
    }

    /* =========================
       UPDATE (CORRIGIDO)
    ========================== */

    @Override
    public void update(Frete f) {

        String sql =
            "UPDATE frete SET " +
            "remetente_id=?, destinatario_id=?, motorista_id=?, veiculo_id=?, " +
            "origem_municipio=?, origem_uf=?, destino_municipio=?, destino_uf=?, " +
            "natureza_carga=?, peso_bruto_kg=?, volumes=?, " +
            "valor_frete_bruto=?, icms_aliquota=?, " +
            "data_prevista_entrega=?, data_entrega_real=?, status=? " +
            "WHERE id=?";

        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, f.getRemetenteId());
            ps.setInt(2, f.getDestinatarioId());
            ps.setInt(3, f.getMotoristaId());
            ps.setInt(4, f.getVeiculoId());

            ps.setString(5, f.getOrigemMunicipio());
            ps.setString(6, f.getOrigemUf());
            ps.setString(7, f.getDestinoMunicipio());
            ps.setString(8, f.getDestinoUf());

            ps.setString(9, f.getNaturezaCarga());

            ps.setBigDecimal(10, f.getPesoBrutoKg());
            ps.setInt(11, f.getVolumes());

            ps.setBigDecimal(12, f.getValorFreteBruto());
            ps.setBigDecimal(13, f.getIcmsAliquota());

            /* PREVISÃO */
            if (f.getDataPrevistaEntrega() != null) {
                ps.setDate(14, Date.valueOf(f.getDataPrevistaEntrega()));
            } else {
                ps.setNull(14, Types.DATE);
            }

            /* REAL */
            if (f.getDataEntregaReal() != null) {
                ps.setTimestamp(15, Timestamp.valueOf(f.getDataEntregaReal()));
            } else {
                ps.setNull(15, Types.TIMESTAMP);
            }

            ps.setString(16, f.getStatus());
            ps.setInt(17, f.getId());

            ps.executeUpdate();

        } catch (Exception e) {
            throw new RuntimeException("Erro ao atualizar frete", e);
        }
    }

    /* =========================
       DELETE
    ========================== */

    @Override
    public void delete(int id) {

        String sql = "DELETE FROM frete WHERE id=?";

        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (Exception e) {
            throw new RuntimeException("Erro ao excluir frete", e);
        }
    }

    /* =========================
       FIND BY ID
    ========================== */

    @Override
    public Frete findById(int id) {

        String sql = "SELECT * FROM frete WHERE id=?";

        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return map(rs);
            }

        } catch (Exception e) {
            throw new RuntimeException(e);
        }

        return null;
    }

    /* =========================
       FIND ALL
    ========================== */

    @Override
    public List<Frete> findAll() {

        List<Frete> lista = new ArrayList<>();

        String sql = "SELECT * FROM frete ORDER BY id DESC";

        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(map(rs));
            }

        } catch (Exception e) {
            throw new RuntimeException(e);
        }

        return lista;
    }

    /* =========================
       PROXIMO NUMERO
    ========================== */

    @Override
    public String proximoNumeroSequencial() {

        String sql = "SELECT COALESCE(MAX(id),0) + 1 AS numero FROM frete";

        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                int numero = rs.getInt("numero");
                return String.format("FRT-%06d", numero);
            }

        } catch (Exception e) {
            throw new RuntimeException(e);
        }

        return "FRT-000001";
    }

    /* =========================
       MAPPER
    ========================== */

    private Frete map(ResultSet rs) throws SQLException {

        Frete f = new Frete();

        f.setId(rs.getInt("id"));
        f.setNumeroFrete(rs.getString("numero_frete"));

        f.setRemetenteId(rs.getInt("remetente_id"));
        f.setDestinatarioId(rs.getInt("destinatario_id"));
        f.setMotoristaId(rs.getInt("motorista_id"));
        f.setVeiculoId(rs.getInt("veiculo_id"));
        f.setUsuarioId(rs.getInt("usuario_id"));

        f.setOrigemMunicipio(rs.getString("origem_municipio"));
        f.setOrigemUf(rs.getString("origem_uf"));
        f.setDestinoMunicipio(rs.getString("destino_municipio"));
        f.setDestinoUf(rs.getString("destino_uf"));

        f.setNaturezaCarga(rs.getString("natureza_carga"));

        f.setPesoBrutoKg(rs.getBigDecimal("peso_bruto_kg"));
        f.setVolumes(rs.getInt("volumes"));

        f.setValorFreteBruto(rs.getBigDecimal("valor_frete_bruto"));
        f.setIcmsAliquota(rs.getBigDecimal("icms_aliquota"));

        // ⚠ GERADOS NO BANCO (continuam aqui só para leitura)
        f.setIcmsValor(rs.getBigDecimal("icms_valor"));
        f.setValorTotal(rs.getBigDecimal("valor_total"));

        Date previsao = rs.getDate("data_prevista_entrega");
        if (previsao != null) {
            f.setDataPrevistaEntrega(previsao.toLocalDate());
        }

        Timestamp real = rs.getTimestamp("data_entrega_real");
        if (real != null) {
            f.setDataEntregaReal(real.toLocalDateTime());
        }

        f.setStatus(rs.getString("status"));

        return f;
    }
}