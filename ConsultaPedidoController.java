package com.cibertec.GestionDeDelivery.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.cibertec.GestionDeDelivery.service.ConsultaPedidoService;

@Controller
@RequestMapping("/consulta-pedidos")
public class ConsultaPedidoController {

    private final ConsultaPedidoService service;

    public ConsultaPedidoController(
            ConsultaPedidoService service) {

        this.service = service;
    }

    @GetMapping
    public String formulario() {
        return "consultas/buscar-pedidos";
    }

    @GetMapping("/{idCliente}")
    public String listar(
            @PathVariable Integer idCliente,
            Model model) {

        model.addAttribute(
                "listaPedidos",
                service.listarPorCliente(idCliente));

        return "consultas/pedidos-cliente";
    }
}