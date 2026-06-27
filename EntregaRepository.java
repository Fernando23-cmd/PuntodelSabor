package com.cibertec.GestionDeDelivery.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.cibertec.GestionDeDelivery.entity.Entrega;

@Repository
public interface EntregaRepository extends JpaRepository<Entrega, Integer> {

    Optional<Entrega> findByPedidoIdPedido(Integer idPedido);

}