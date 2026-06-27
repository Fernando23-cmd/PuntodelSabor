package com.cibertec.GestionDeDelivery.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.cibertec.GestionDeDelivery.entity.Pedido;

public interface ConsultaPedidoRepository
        extends JpaRepository<Pedido, Integer>{

    List<Pedido> findByClienteId(Integer idCliente);

}