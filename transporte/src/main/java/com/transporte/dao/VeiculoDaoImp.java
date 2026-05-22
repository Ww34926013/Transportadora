package com.transporte.dao;

import com.transporte.bean.Veiculo;
import com.transporte.util.ConnectionFactory;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class VeiculoDaoImp implements VeiculoDao {
	
	 /* =========================
    FONT - NICO STEPPAT(ALURA) - PEQUENO GAFONHOTO E NERI  
    ========================== */

    /*
     * LISTAR
     */
    @Override
    public List<Veiculo> findAll() {

        List<Veiculo> lista =
            new ArrayList<>();

        String sql =

            "SELECT " +
            "v.*, " +
            "u.nome AS usuario_nome " +

            "FROM veiculo v " +

            "LEFT JOIN usuario_frete u " +
            "ON u.id = v.usuario_id " +

            "ORDER BY v.id DESC";

        try(
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql);

            ResultSet rs =
                ps.executeQuery()
        ){

            while(rs.next()){

                lista.add(map(rs));
            }

        } catch(Exception e){

            throw new RuntimeException(e);
        }

        return lista;
    }

    /*
     * BUSCAR POR ID
     */
    @Override
    public Veiculo findById(int id) {

        String sql =
            "SELECT * FROM veiculo WHERE id=?";

        try(
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ){

            ps.setInt(1, id);

            try(ResultSet rs = ps.executeQuery()){

                if(rs.next()){

                    return map(rs);
                }
            }

        } catch(Exception e){

            throw new RuntimeException(e);
        }

        return null;
    }

    /*
     * SALVAR
     */
    @Override
    public void save(Veiculo v) {

        String sql =

            "INSERT INTO veiculo " +

            "(" +
            "placa, " +
            "tipo, " +
            "rntrc, " +
            "ano_fabricacao, " +
            "tara_kg, " +
            "capacidade_kg, " +
            "volume_m3, " +
            "status, " +
            "usuario_id" +
            ") " +

            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try(
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ){

            ps.setString(1, v.getPlaca());

            ps.setString(2, v.getTipo());

            ps.setString(3, v.getRntrc());

            /*
             * ANO
             */
            if(v.getAnoFabricacao() != null){

                ps.setInt(
                    4,
                    v.getAnoFabricacao()
                );

            } else {

                ps.setNull(
                    4,
                    Types.INTEGER
                );
            }

            /*
             * TARA
             */
            if(v.getTaraKg() != null){

                ps.setBigDecimal(
                    5,
                    v.getTaraKg()
                );

            } else {

                ps.setNull(
                    5,
                    Types.NUMERIC
                );
            }

            /*
             * CAPACIDADE
             */
            if(v.getCapacidadeKg() != null){

                ps.setBigDecimal(
                    6,
                    v.getCapacidadeKg()
                );

            } else {

                ps.setNull(
                    6,
                    Types.NUMERIC
                );
            }

            /*
             * VOLUME
             */
            if(v.getVolumeM3() != null){

                ps.setBigDecimal(
                    7,
                    v.getVolumeM3()
                );

            } else {

                ps.setNull(
                    7,
                    Types.NUMERIC
                );
            }

            ps.setString(
                8,
                v.getStatus()
            );

            /*
             * USUARIO
             */
            if(v.getUsuarioId() != null){

                ps.setInt(
                    9,
                    v.getUsuarioId()
                );

            } else {

                ps.setNull(
                    9,
                    Types.INTEGER
                );
            }

            ps.executeUpdate();

        } catch(Exception e){

            throw new RuntimeException(e);
        }
    }

    /*
     * EXISTE PLACA
     */
    @Override
    public boolean existePlaca(String placa) {

        String sql =
            "SELECT 1 FROM veiculo WHERE placa=?";

        try(
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ){

            ps.setString(1, placa);

            ResultSet rs =
                ps.executeQuery();

            return rs.next();

        } catch(Exception e){

            throw new RuntimeException(e);
        }
    }

    /*
     * EXISTE OUTRA PLACA
     */
    @Override
    public boolean existePlacaOutra(
            String placa,
            int id
    ) {

        String sql =

            "SELECT 1 " +
            "FROM veiculo " +
            "WHERE placa=? " +
            "AND id<>?";

        try(
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ){

            ps.setString(1, placa);

            ps.setInt(2, id);

            ResultSet rs =
                ps.executeQuery();

            return rs.next();

        } catch(Exception e){

            throw new RuntimeException(e);
        }
    }

    /*
     * POSSUI FRETE
     */
    @Override
    public boolean possuiFrete(int veiculoId) {

        String sql =

            "SELECT 1 " +
            "FROM frete " +
            "WHERE veiculo_id=? " +
            "LIMIT 1";

        try(
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ){

            ps.setInt(1, veiculoId);

            ResultSet rs =
                ps.executeQuery();

            return rs.next();

        } catch(Exception e){

            throw new RuntimeException(e);
        }
    }

    /*
     * ATUALIZAR
     */
    @Override
    public void update(Veiculo v) {

        String sql =

            "UPDATE veiculo SET " +

            "placa=?, " +
            "tipo=?, " +
            "rntrc=?, " +
            "ano_fabricacao=?, " +
            "tara_kg=?, " +
            "capacidade_kg=?, " +
            "volume_m3=?, " +
            "status=?, " +
            "updated_at=NOW() " +

            "WHERE id=?";

        try(
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ){

            ps.setString(1, v.getPlaca());

            ps.setString(2, v.getTipo());

            ps.setString(3, v.getRntrc());

            ps.setObject(
                4,
                v.getAnoFabricacao()
            );

            ps.setBigDecimal(
                5,
                v.getTaraKg()
            );

            ps.setBigDecimal(
                6,
                v.getCapacidadeKg()
            );

            ps.setBigDecimal(
                7,
                v.getVolumeM3()
            );

            ps.setString(
                8,
                v.getStatus()
            );

            ps.setInt(
                9,
                v.getId()
            );

            ps.executeUpdate();

        } catch(Exception e){

            throw new RuntimeException(e);
        }
    }

    /*
     * EXCLUIR
     */
    @Override
    public void delete(int id) {

        /*
         * VALIDA FRETE
         */
        if(possuiFrete(id)){

            throw new RuntimeException(

                "Este veículo possui fretes vinculados " +
                "e não pode ser excluído."

            );
        }

        String sql =
            "DELETE FROM veiculo WHERE id=?";

        try(
            Connection con =
                ConnectionFactory.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ){

            ps.setInt(1, id);

            int linhas =
                ps.executeUpdate();

            /*
             * NAO ENCONTROU
             */
            if(linhas == 0){

                throw new RuntimeException(
                    "Veículo não encontrado."
                );
            }

        } catch(Exception e){

            throw new RuntimeException(e);
        }
    }

    /*
     * MAP
     */
    private Veiculo map(ResultSet rs)
            throws SQLException {

        Veiculo v =
            new Veiculo();

        v.setId(
            rs.getInt("id")
        );

        v.setPlaca(
            rs.getString("placa")
        );

        v.setTipo(
            rs.getString("tipo")
        );

        v.setRntrc(
            rs.getString("rntrc")
        );

        v.setAnoFabricacao(
            (Integer)
            rs.getObject("ano_fabricacao")
        );

        v.setTaraKg(
            rs.getBigDecimal("tara_kg")
        );

        v.setCapacidadeKg(
            rs.getBigDecimal("capacidade_kg")
        );

        v.setVolumeM3(
            rs.getBigDecimal("volume_m3")
        );

        v.setStatus(
            rs.getString("status")
        );

        v.setUsuarioId(
            (Integer)
            rs.getObject("usuario_id")
        );

        try{

            v.setUsuarioNome(
                rs.getString("usuario_nome")
            );

        } catch(Exception e){
        }

        return v;
    }
}