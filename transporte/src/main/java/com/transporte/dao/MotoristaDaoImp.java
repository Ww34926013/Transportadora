package com.transporte.dao;

import com.transporte.bean.Motorista;
import com.transporte.util.ConnectionFactory;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;

import java.util.ArrayList;
import java.util.List;

public class MotoristaDaoImp implements MotoristaDao {
	
	 /* =========================
    FONT - NICO STEPPAT(ALURA) - PEQUENO GAFONHOTO E NERI  
    ========================== */

    @Override
    public List<Motorista> findAll() {

        List<Motorista> lista = new ArrayList<>();

        String sql =
            "SELECT m.*, u.nome AS usuario_nome " +
            "FROM motorista m " +
            "LEFT JOIN usuario_frete u " +
            "ON u.id = m.usuario_id " +
            "ORDER BY m.id DESC";

        try (
            Connection con = ConnectionFactory.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {

            while(rs.next()) {

                lista.add(map(rs));
            }

        } catch (Exception e) {

            throw new RuntimeException(e);
        }

        return lista;
    }

    @Override
    public Motorista findById(int id) {

        String sql =
            "SELECT * FROM motorista WHERE id=?";

        try (
            Connection con = ConnectionFactory.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, id);

            try(ResultSet rs = ps.executeQuery()) {

                if(rs.next()) {

                    return map(rs);
                }
            }

        } catch (Exception e) {

            throw new RuntimeException(e);
        }

        return null;
    }

    @Override
    public void save(Motorista m) {

        String sql =
            "INSERT INTO motorista (" +
            "nome, " +
            "cpf, " +
            "data_nascimento, " +
            "telefone, " +
            "cnh_numero, " +
            "cnh_categoria, " +
            "cnh_validade, " +
            "tipo_vinculo, " +
            "status, " +
            "usuario_id" +
            ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (
            Connection con = ConnectionFactory.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, m.getNome());
            ps.setString(2, m.getCpf());

            /*
             * DATA NASCIMENTO
             */
            if(m.getDataNascimento() != null){

                ps.setDate(
                    3,
                    Date.valueOf(m.getDataNascimento())
                );

            } else {

                ps.setNull(3, Types.DATE);
            }

            ps.setString(4, m.getTelefone());
            ps.setString(5, m.getCnhNumero());
            ps.setString(6, m.getCnhCategoria());

            /*
             * CNH VALIDADE
             */
            if(m.getCnhValidade() != null){

                ps.setDate(
                    7,
                    Date.valueOf(m.getCnhValidade())
                );

            } else {

                ps.setNull(7, Types.DATE);
            }

            ps.setString(8, m.getTipoVinculo());
            ps.setString(9, m.getStatus());

            /*
             * USUARIO ID
             */
            if(m.getUsuarioId() != null){

                ps.setInt(10, m.getUsuarioId());

            } else {

                ps.setNull(10, Types.INTEGER);
            }

            ps.executeUpdate();

        } catch (SQLException e) {

            throw new RuntimeException(e);
        }
    }

    @Override
    public void update(Motorista m) {

        String sql =
            "UPDATE motorista SET " +
            "nome=?, " +
            "cpf=?, " +
            "data_nascimento=?, " +
            "telefone=?, " +
            "cnh_numero=?, " +
            "cnh_categoria=?, " +
            "cnh_validade=?, " +
            "tipo_vinculo=?, " +
            "status=?, " +
            "updated_at=NOW() " +
            "WHERE id=?";

        try (
            Connection con = ConnectionFactory.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, m.getNome());
            ps.setString(2, m.getCpf());

            /*
             * DATA NASCIMENTO
             */
            if(m.getDataNascimento() != null){

                ps.setDate(
                    3,
                    Date.valueOf(m.getDataNascimento())
                );

            } else {

                ps.setNull(3, Types.DATE);
            }

            ps.setString(4, m.getTelefone());
            ps.setString(5, m.getCnhNumero());
            ps.setString(6, m.getCnhCategoria());

            /*
             * CNH VALIDADE
             */
            if(m.getCnhValidade() != null){

                ps.setDate(
                    7,
                    Date.valueOf(m.getCnhValidade())
                );

            } else {

                ps.setNull(7, Types.DATE);
            }

            ps.setString(8, m.getTipoVinculo());
            ps.setString(9, m.getStatus());

            ps.setInt(10, m.getId());

            ps.executeUpdate();

        } catch (Exception e) {

            throw new RuntimeException(e);
        }
    }

    /*
     * VALIDA SE MOTORISTA POSSUI FRETE
     */
    @Override
    public boolean possuiFrete(int id) {

        String sql =
            "SELECT 1 FROM frete " +
            "WHERE motorista_id = ? " +
            "LIMIT 1";

        try (
            Connection con = ConnectionFactory.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            return rs.next();

        } catch (SQLException e) {

            throw new RuntimeException(e);
        }
    }

    @Override
    public void delete(int id) {

        /*
         * VALIDA FRETE VINCULADO
         */
        if(possuiFrete(id)){

            throw new RuntimeException(
                "Este motorista possui fretes vinculados e não pode ser excluído."
            );
        }

        String sql =
            "DELETE FROM motorista WHERE id=?";

        try (
            Connection con = ConnectionFactory.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, id);

            ps.executeUpdate();

        } catch (SQLException e) {

            throw new RuntimeException(
                "Erro ao excluir motorista."
            );
        }
    }

    @Override
    public boolean existeCpf(String cpf) {

        String sql =
            "SELECT 1 FROM motorista WHERE cpf=?";

        try (
            Connection con = ConnectionFactory.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, cpf);

            ResultSet rs = ps.executeQuery();

            return rs.next();

        } catch (SQLException e) {

            throw new RuntimeException(e);
        }
    }

    @Override
    public boolean existeCnh(String cnh) {

        String sql =
            "SELECT 1 FROM motorista WHERE cnh_numero=?";

        try (
            Connection con = ConnectionFactory.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, cnh);

            ResultSet rs = ps.executeQuery();

            return rs.next();

        } catch (SQLException e) {

            throw new RuntimeException(e);
        }
    }

    @Override
    public boolean existeCpfOutro(String cpf, int id) {

        String sql =
            "SELECT 1 FROM motorista " +
            "WHERE cpf=? AND id<>?";

        try (
            Connection con = ConnectionFactory.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, cpf);
            ps.setInt(2, id);

            ResultSet rs = ps.executeQuery();

            return rs.next();

        } catch (SQLException e) {

            throw new RuntimeException(e);
        }
    }

    @Override
    public boolean existeCnhOutro(String cnh, int id) {

        String sql =
            "SELECT 1 FROM motorista " +
            "WHERE cnh_numero=? AND id<>?";

        try (
            Connection con = ConnectionFactory.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, cnh);
            ps.setInt(2, id);

            ResultSet rs = ps.executeQuery();

            return rs.next();

        } catch (SQLException e) {

            throw new RuntimeException(e);
        }
    }

    /*
     * MAP
     */
    private Motorista map(ResultSet rs)
            throws SQLException {

        Motorista m = new Motorista();

        m.setId(rs.getInt("id"));
        m.setNome(rs.getString("nome"));
        m.setCpf(rs.getString("cpf"));

        /*
         * DATA NASCIMENTO
         */
        Date nascimento =
            rs.getDate("data_nascimento");

        if(nascimento != null){

            m.setDataNascimento(
                nascimento.toLocalDate()
            );
        }

        m.setTelefone(rs.getString("telefone"));
        m.setCnhNumero(rs.getString("cnh_numero"));
        m.setCnhCategoria(rs.getString("cnh_categoria"));

        /*
         * CNH VALIDADE
         */
        Date validade =
            rs.getDate("cnh_validade");

        if(validade != null){

            m.setCnhValidade(
                validade.toLocalDate()
            );
        }

        m.setTipoVinculo(
            rs.getString("tipo_vinculo")
        );

        m.setStatus(
            rs.getString("status")
        );

        m.setUsuarioId(
            (Integer) rs.getObject("usuario_id")
        );

        try {

            m.setUsuarioNome(
                rs.getString("usuario_nome")
            );

        } catch(Exception e) {
        }

        return m;
    }
}