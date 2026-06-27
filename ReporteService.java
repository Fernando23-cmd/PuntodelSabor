package com.cibertec.GestionDeDelivery.service;

import org.springframework.stereotype.Service;


import com.cibertec.GestionDeDelivery.repository.ReporteRepository;

@Service
public class ReporteService {

    private final ReporteRepository repository;

    public ReporteService(ReporteRepository repository) {
        this.repository = repository;
    }

    public Double ventasTotales() {
        return repository.ventasTotales();
    }
}