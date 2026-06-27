package com.cibertec.GestionDeDelivery.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.cibertec.GestionDeDelivery.entity.Producto;

public interface ConsultaProductoRepository
        extends JpaRepository<Producto, Integer>{

    List<Producto> findByRestauranteId(Integer idRestaurante);

}