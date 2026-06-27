package com.cibertec.GestionDeDelivery.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.cibertec.GestionDeDelivery.entity.Pago;

@Repository
public interface PagoRepository extends JpaRepository<Pago, Integer> {

    Optional<Pago> findByPedidoIdPedido(Integer idPedido);

}