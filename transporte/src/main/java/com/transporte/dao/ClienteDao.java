package com.transporte.dao;

import com.transporte.bean.Cliente;
import java.util.List;

public interface ClienteDao {

    List<Cliente> findAll();

    Cliente findById(int id);

    void save(Cliente c);

    void update(Cliente c);

    void delete(int id);

    boolean existeDocumento(String documento);

    boolean existeDocumentoOutro(String documento, int id);

    /*
     * VALIDA FRETE
     */
    boolean possuiFrete(int id);

    /* =========================
       FILTRO TIPO CLIENTE
    ========================== */

    List<Cliente> findRemetentes();

    List<Cliente> findDestinatarios();
}