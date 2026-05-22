package com.transporte.dao;

import com.transporte.bean.Usuario;
import com.transporte.util.ConnectionFactory;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDaoImp implements UsuarioDao {
	
	 /* =========================
    FONT - NICO STEPPAT(ALURA) 
    ========================== */

    private static final String TABLE = "usuario_frete";

    @Override
    public void update(Usuario usuario) {
        // Lógica de senha opcional para não apagar a senha atual se o campo no JSP vier vazio
        boolean temNovaSenha = (usuario.getPassword() != null && !usuario.getPassword().trim().isEmpty());
        
        // Note que atualizamos o updated_at explicitamente com NOW()
        StringBuilder sql = new StringBuilder("UPDATE " + TABLE + " SET nome=?, email=?, pais=?, role=?, updated_at=NOW()");
        
        if (temNovaSenha) {
            sql.append(", password=?");
        }
        sql.append(" WHERE id=?");

        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {
            
            ps.setString(1, usuario.getNome());
            ps.setString(2, usuario.getEmail());
            ps.setString(3, usuario.getPais());
            ps.setString(4, usuario.getRole()); // Grava ADMIN ou USER
            
            if (temNovaSenha) {
                ps.setString(5, usuario.getPassword());
                ps.setInt(6, usuario.getId());
            } else {
                ps.setInt(5, usuario.getId());
            }

            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erro ao atualizar usuario_frete com auditoria", e);
        }
    }

    @Override
    public void save(Usuario usuario) {
        // No INSERT, não enviamos created_at nem updated_at, pois o DEFAULT NOW() do banco resolve
        String sql = "INSERT INTO " + TABLE + " (nome, password, email, pais, role) VALUES (?, ?, ?, ?, ?)";
        
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, usuario.getNome());
            ps.setString(2, usuario.getPassword());
            ps.setString(3, usuario.getEmail());
            ps.setString(4, usuario.getPais());
            ps.setString(5, usuario.getRole()); // Define o nível de acesso inicial
            
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erro ao inserir novo usuário em usuario_frete", e);
        }
    }

    @Override
    public List<Usuario> findAll() {
        List<Usuario> usuarios = new ArrayList<>();
        // Ordenando pelos mais recentes (usando o novo campo created_at)
        String sql = "SELECT * FROM " + TABLE + " ORDER BY created_at DESC";

        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                usuarios.add(mapResultSet(rs));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Erro ao listar com auditoria", e);
        }
        return usuarios;
    }

    @Override
    public Usuario findById(int id) {
        String sql = "SELECT * FROM " + TABLE + " WHERE id = ?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapResultSet(rs);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Erro ao buscar usuário", e);
        }
        return null;
    }

    @Override
    public void delete(int id) {
        String sql = "DELETE FROM " + TABLE + " WHERE id = ?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erro ao deletar usuário", e);
        }
    }

    @Override
    public Usuario login(String email, String senha) {
        String sql = "SELECT * FROM " + TABLE + " WHERE email = ? AND password = ?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, senha);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapResultSet(rs);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Erro ao autenticar", e);
        }
        return null;
    }

    private Usuario mapResultSet(ResultSet rs) throws SQLException {
        Usuario u = new Usuario();
        u.setId(rs.getInt("id"));
        u.setNome(rs.getString("nome"));
        u.setPassword(rs.getString("password"));
        u.setEmail(rs.getString("email"));
        u.setPais(rs.getString("pais"));
        u.setRole(rs.getString("role")); // Mapeia o nível de acesso para o Bean
        return u;
    }
}