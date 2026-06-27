package com.cibertec.GestionDeDelivery.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;

import com.cibertec.GestionDeDelivery.entity.Producto;
import com.cibertec.GestionDeDelivery.service.ProductoService;
import com.cibertec.GestionDeDelivery.service.RestauranteService;

@Controller
@RequestMapping("/productos")
public class ProductoController {

    private final ProductoService service;
    private final RestauranteService restauranteService;

    public ProductoController(
            ProductoService service,
            RestauranteService restauranteService) {

        this.service = service;
        this.restauranteService = restauranteService;
    }

    @GetMapping
    public String listar(Model model) {

        model.addAttribute(
                "listaProductos",
                service.listar());

        return "producto/lista";
    }

    @GetMapping("/cliente/{idRestaurante}")
    public String listarCliente(
            @PathVariable Integer idRestaurante,
            HttpSession session,
            Model model) {

        model.addAttribute(
                "listaProductos",
                service.listarPorRestaurante(idRestaurante));

        model.addAttribute(
                "idPedido",
                session.getAttribute("idPedido"));

        return "producto/cliente";
    }

    @GetMapping("/nuevo")
    public String nuevo(Model model) {

        model.addAttribute(
                "producto",
                new Producto());

        model.addAttribute(
                "listaRestaurantes",
                restauranteService.listar());

        return "producto/formulario";
    }

    @PostMapping("/guardar")
    public String guardar(
            @ModelAttribute Producto producto) {

        service.guardar(producto);

        return "redirect:/productos";
    }

    @GetMapping("/editar/{id}")
    public String editar(
            @PathVariable Integer id,
            Model model) {

        model.addAttribute(
                "producto",
                service.buscar(id));

        model.addAttribute(
                "listaRestaurantes",
                restauranteService.listar());

        return "producto/formulario";
    }

    @GetMapping("/eliminar/{id}")
    public String eliminar(
            @PathVariable Integer id) {

        service.eliminar(id);

        return "redirect:/productos";
    }
}