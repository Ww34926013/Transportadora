package com.transporte.dao;

import java.util.List;
import com.transporte.bean.Usuario;

public interface UsuarioDao {

    List<Usuario> findAll();

    Usuario findById(int id);

    void save(Usuario usuario);

    void update(Usuario usuario);

    void delete(int id);

    // 🔐 LOGIN (ESSENCIAL)
    Usuario login(String email, String senha);
}