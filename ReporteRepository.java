package com.cibertec.GestionDeDelivery.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.cibertec.GestionDeDelivery.entity.Pedido;

public interface ReporteRepository extends JpaRepository<Pedido,Integer> {

    @Query("""
            SELECT SUM(p.totalPedido)
            FROM Pedido p
            WHERE p.estadoPedido='ENTREGADO'
           """)
    Double ventasTotales();

}