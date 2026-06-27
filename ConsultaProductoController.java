package com.cibertec.GestionDeDelivery.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.cibertec.GestionDeDelivery.service.ConsultaProductoService;

@Controller
@RequestMapping("/consulta-productos")
public class ConsultaProductoController {

    private final ConsultaProductoService service;

    public ConsultaProductoController(
            ConsultaProductoService service) {

        this.service = service;
    }

    @GetMapping
    public String formulario() {
        return "consultas/buscar-productos";
    }

    @GetMapping("/{idRestaurante}")
    public String listar(
            @PathVariable Integer idRestaurante,
            Model model) {

        model.addAttribute(
                "listaProductos",
                service.listarPorRestaurante(idRestaurante));

        return "consultas/productos-restaurante";
    }
}