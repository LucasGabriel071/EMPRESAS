package com.app.rh.repository;

import org.springframework.data.repository.CrudRepository;
import com.app.rh.models.Empresa;

public interface EmpresaRepository extends CrudRepository<Empresa, Long> {

    // Método customizado para busca, exigido pelo Desafio Extra (Busca)
    Empresa findById(long id);

    // Método para busca por nome da empresa (para a busca geral)
    Iterable<Empresa> findByNomeEmpresa(String nomeEmpresa);
}