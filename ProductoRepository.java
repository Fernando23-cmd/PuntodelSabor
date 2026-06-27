package com.cibertec.GestionDeDelivery.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.cibertec.GestionDeDelivery.entity.Producto;

import jakarta.transaction.Transactional;

@Repository
public interface ProductoRepository extends JpaRepository<Producto, Integer> {

    List<Producto> findByRestauranteId(Integer idRestaurante);

    @Transactional
    @Modifying
    @Query("""
            UPDATE Producto p
            SET p.stock = p.stock - :cantidad
            WHERE p.id = :idProducto
            """)
    int actualizarStock(
            @Param("idProducto") Integer idProducto,
            @Param("cantidad") Integer cantidad);

}