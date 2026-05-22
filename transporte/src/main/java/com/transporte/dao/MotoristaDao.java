package com.transporte.dao;

import com.transporte.bean.Motorista;

import java.util.List;

public interface MotoristaDao {

    List<Motorista> findAll();

    Motorista findById(int id);

    void save(Motorista motorista);

    void update(Motorista motorista);

    void delete(int id);

    /*
     * VALIDA SE POSSUI FRETE
     */
    boolean possuiFrete(int id);

    boolean existeCpf(String cpf);

    boolean existeCnh(String cnh);

    boolean existeCpfOutro(String cpf, int id);

    boolean existeCnhOutro(String cnh, int id);
}