package com.transporte.dao;

import com.transporte.bean.Cliente;
import com.transporte.util.ConnectionFactory;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;

import java.util.ArrayList;
import java.util.List;

public class ClienteDaoImp implements ClienteDao {
	
	 /* =========================
    FONT - NICO STEPPAT(ALURA) - PEQUENO GAFONHOTO E NERI  
    ========================== */

    /* =========================
       SAVE
    ========================== */
    @Override
    public void save(Cliente c) {

        String sql =
            "INSERT INTO cliente (" +
            "razao_social, nome_fantasia, tipo_pessoa, documento, " +
            "data_nascimento_fundacao, inscricao_estadual, inscricao_municipal, " +
            "iss_retido_fonte, consumidor_final, produtor_rural, tipo_cliente, " +
            "cep, logradouro, numero, uf, bairro, municipio, complemento, " +
            "telefone, email, observacao, status, usuario_id" +
            ") VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";

        try (
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ) {

            ps.setString(1, c.getRazaoSocial());
            ps.setString(2, c.getNomeFantasia());
            ps.setString(3, c.getTipoPessoa());
            ps.setString(4, c.getDocumento());

            /*
             * DATA NASCIMENTO/FUNDACAO
             */
            if(c.getDataNascimentoFundacao() != null){

                ps.setDate(
                    5,
                    Date.valueOf(
                        c.getDataNascimentoFundacao()
                    )
                );

            } else {

                ps.setNull(5, Types.DATE);
            }

            ps.setString(
                6,
                c.getInscricaoEstadual()
            );

            ps.setString(
                7,
                c.getInscricaoMunicipal()
            );

            ps.setBoolean(
                8,
                c.isIssRetidoFonte()
            );

            ps.setBoolean(
                9,
                c.isConsumidorFinal()
            );

            ps.setBoolean(
                10,
                c.isProdutorRural()
            );

            ps.setString(
                11,
                c.getTipoCliente()
            );

            ps.setString(12, c.getCep());
            ps.setString(13, c.getLogradouro());
            ps.setString(14, c.getNumero());
            ps.setString(15, c.getUf());
            ps.setString(16, c.getBairro());
            ps.setString(17, c.getMunicipio());
            ps.setString(18, c.getComplemento());

            ps.setString(19, c.getTelefone());
            ps.setString(20, c.getEmail());
            ps.setString(21, c.getObservacao());

            ps.setString(22, c.getStatus());

            ps.setInt(23, c.getUsuarioId());

            ps.executeUpdate();

        } catch(SQLException e){

            throw new RuntimeException(e);
        }
    }

    /* =========================
       UPDATE
    ========================== */
    @Override
    public void update(Cliente c) {

        String sql =
            "UPDATE cliente SET " +
            "razao_social=?, " +
            "nome_fantasia=?, " +
            "tipo_pessoa=?, " +
            "documento=?, " +
            "data_nascimento_fundacao=?, " +
            "inscricao_estadual=?, " +
            "inscricao_municipal=?, " +
            "iss_retido_fonte=?, " +
            "consumidor_final=?, " +
            "produtor_rural=?, " +
            "tipo_cliente=?, " +
            "cep=?, " +
            "logradouro=?, " +
            "numero=?, " +
            "uf=?, " +
            "bairro=?, " +
            "municipio=?, " +
            "complemento=?, " +
            "telefone=?, " +
            "email=?, " +
            "observacao=?, " +
            "status=? " +
            "WHERE id=?";

        try (
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ) {

            ps.setString(1, c.getRazaoSocial());
            ps.setString(2, c.getNomeFantasia());
            ps.setString(3, c.getTipoPessoa());
            ps.setString(4, c.getDocumento());

            /*
             * DATA
             */
            if(c.getDataNascimentoFundacao() != null){

                ps.setDate(
                    5,
                    Date.valueOf(
                        c.getDataNascimentoFundacao()
                    )
                );

            } else {

                ps.setNull(5, Types.DATE);
            }

            ps.setString(
                6,
                c.getInscricaoEstadual()
            );

            ps.setString(
                7,
                c.getInscricaoMunicipal()
            );

            ps.setBoolean(
                8,
                c.isIssRetidoFonte()
            );

            ps.setBoolean(
                9,
                c.isConsumidorFinal()
            );

            ps.setBoolean(
                10,
                c.isProdutorRural()
            );

            ps.setString(
                11,
                c.getTipoCliente()
            );

            ps.setString(12, c.getCep());
            ps.setString(13, c.getLogradouro());
            ps.setString(14, c.getNumero());
            ps.setString(15, c.getUf());
            ps.setString(16, c.getBairro());
            ps.setString(17, c.getMunicipio());
            ps.setString(18, c.getComplemento());

            ps.setString(19, c.getTelefone());
            ps.setString(20, c.getEmail());
            ps.setString(21, c.getObservacao());

            ps.setString(22, c.getStatus());

            ps.setInt(23, c.getId());

            ps.executeUpdate();

        } catch(SQLException e){

            throw new RuntimeException(e);
        }
    }

    /* =========================
       DELETE
    ========================== */
    @Override
    public void delete(int id) {

        /*
         * VALIDA FRETE
         */
        if(possuiFrete(id)){

            throw new RuntimeException(
                "Este cliente possui fretes vinculados e não pode ser excluído."
            );
        }

        String sql =
            "DELETE FROM cliente WHERE id=?";

        try (
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ) {

            ps.setInt(1, id);

            int linhasAfetadas =
                ps.executeUpdate();

            /*
             * VALIDACAO
             */
            if(linhasAfetadas == 0){

                throw new RuntimeException(
                    "Cliente não encontrado."
                );
            }

        } catch(SQLException e){

            throw new RuntimeException(
                "Erro ao excluir cliente."
            );
        }
    }

    /* =========================
       POSSUI FRETE
    ========================== */
    @Override
    public boolean possuiFrete(int clienteId) {

        /*
         * AJUSTE OS CAMPOS
         * CONFORME SUA TABELA FRETE
         */
        String sql =
            "SELECT 1 " +
            "FROM frete " +
            "WHERE remetente_id=? " +
            "OR destinatario_id=? " +
            "LIMIT 1";

        try (
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ) {

            ps.setInt(1, clienteId);
            ps.setInt(2, clienteId);

            ResultSet rs =
                ps.executeQuery();

            return rs.next();

        } catch(SQLException e){

            throw new RuntimeException(e);
        }
    }

    /* =========================
       FIND BY ID
    ========================== */
    @Override
    public Cliente findById(int id) {

        String sql =
            "SELECT * FROM cliente WHERE id=?";

        try (
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ) {

            ps.setInt(1, id);

            ResultSet rs =
                ps.executeQuery();

            if(rs.next()){

                return map(rs);
            }

        } catch(SQLException e){

            throw new RuntimeException(e);
        }

        return null;
    }

    /* =========================
       FIND ALL
    ========================== */
    @Override
    public List<Cliente> findAll() {

        List<Cliente> lista =
            new ArrayList<>();

        String sql =
            "SELECT * FROM cliente " +
            "ORDER BY id DESC";

        try (
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql);

            ResultSet rs =
                ps.executeQuery()
        ) {

            while(rs.next()){

                lista.add(
                    map(rs)
                );
            }

        } catch(SQLException e){

            throw new RuntimeException(e);
        }

        return lista;
    }

    /* =========================
       REMETENTES
    ========================== */
    @Override
    public List<Cliente> findRemetentes() {

        List<Cliente> lista =
            new ArrayList<>();

        String sql =
            "SELECT * FROM cliente " +
            "WHERE UPPER(tipo_cliente) " +
            "IN ('REMETENTE', 'AMBOS') " +
            "ORDER BY razao_social";

        try (
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql);

            ResultSet rs =
                ps.executeQuery()
        ) {

            while(rs.next()){

                lista.add(
                    map(rs)
                );
            }

        } catch(SQLException e){

            throw new RuntimeException(e);
        }

        return lista;
    }

    /* =========================
       DESTINATARIOS
    ========================== */
    @Override
    public List<Cliente> findDestinatarios() {

        List<Cliente> lista =
            new ArrayList<>();

        String sql =
            "SELECT * FROM cliente " +
            "WHERE UPPER(tipo_cliente) " +
            "IN ('DESTINATARIO', 'DESTINATÁRIO', 'AMBOS') " +
            "ORDER BY razao_social";

        try (
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql);

            ResultSet rs =
                ps.executeQuery()
        ) {

            while(rs.next()){

                lista.add(
                    map(rs)
                );
            }

        } catch(SQLException e){

            throw new RuntimeException(e);
        }

        return lista;
    }

    /* =========================
       DOCUMENTO DUPLICADO
    ========================== */
    @Override
    public boolean existeDocumento(String documento) {

        String sql =
            "SELECT 1 FROM cliente " +
            "WHERE documento=?";

        try (
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ) {

            ps.setString(1, documento);

            ResultSet rs =
                ps.executeQuery();

            return rs.next();

        } catch(SQLException e){

            throw new RuntimeException(e);
        }
    }

    @Override
    public boolean existeDocumentoOutro(
            String documento,
            int id
    ) {

        String sql =
            "SELECT 1 FROM cliente " +
            "WHERE documento=? " +
            "AND id<>?";

        try (
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ) {

            ps.setString(1, documento);
            ps.setInt(2, id);

            ResultSet rs =
                ps.executeQuery();

            return rs.next();

        } catch(SQLException e){

            throw new RuntimeException(e);
        }
    }

    /* =========================
       MAP
    ========================== */
    private Cliente map(ResultSet rs)
            throws SQLException {

        Cliente c =
            new Cliente();

        c.setId(
            rs.getInt("id")
        );

        c.setRazaoSocial(
            rs.getString("razao_social")
        );

        c.setNomeFantasia(
            rs.getString("nome_fantasia")
        );

        c.setTipoPessoa(
            rs.getString("tipo_pessoa")
        );

        c.setDocumento(
            rs.getString("documento")
        );

        /*
         * DATA
         */
        Date data =
            rs.getDate(
                "data_nascimento_fundacao"
            );

        if(data != null){

            c.setDataNascimentoFundacao(
                data.toLocalDate()
            );
        }

        c.setInscricaoEstadual(
            rs.getString(
                "inscricao_estadual"
            )
        );

        c.setInscricaoMunicipal(
            rs.getString(
                "inscricao_municipal"
            )
        );

        c.setIssRetidoFonte(
            rs.getBoolean(
                "iss_retido_fonte"
            )
        );

        c.setConsumidorFinal(
            rs.getBoolean(
                "consumidor_final"
            )
        );

        c.setProdutorRural(
            rs.getBoolean(
                "produtor_rural"
            )
        );

        c.setTipoCliente(
            rs.getString(
                "tipo_cliente"
            )
        );

        c.setCep(
            rs.getString("cep")
        );

        c.setLogradouro(
            rs.getString("logradouro")
        );

        c.setNumero(
            rs.getString("numero")
        );

        c.setUf(
            rs.getString("uf")
        );

        c.setBairro(
            rs.getString("bairro")
        );

        c.setMunicipio(
            rs.getString("municipio")
        );

        c.setComplemento(
            rs.getString("complemento")
        );

        c.setTelefone(
            rs.getString("telefone")
        );

        c.setEmail(
            rs.getString("email")
        );

        c.setObservacao(
            rs.getString("observacao")
        );

        c.setStatus(
            rs.getString("status")
        );

        c.setUsuarioId(
            rs.getInt("usuario_id")
        );

        return c;
    }
}