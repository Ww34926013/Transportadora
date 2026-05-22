
package com.transporte.dao;

import java.util.List;

import com.transporte.bean.Frete;

public interface FreteDao {

    void save(Frete f);

    void update(Frete f);

    void delete(int id);

    Frete findById(int id);

    List<Frete> findAll();

    /* =========================
       GERAR NÚMERO FRETE
    ========================== */

    String proximoNumeroSequencial();
}

