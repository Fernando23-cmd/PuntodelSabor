package com.cibertec.GestionDeDelivery.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.cibertec.GestionDeDelivery.service.EntregaService;

@Controller
public class EntregaController {

    private final EntregaService entregaService;

    public EntregaController(EntregaService entregaService) {
        this.entregaService = entregaService;
    }

    @GetMapping("/entregas")
    public String listarEntregas(Model model){

        model.addAttribute(
                "listaEntregas",
                entregaService.listar());

        return "entrega/listar";
    }
}