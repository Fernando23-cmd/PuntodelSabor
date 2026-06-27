package com.cibertec.GestionDeDelivery.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.cibertec.GestionDeDelivery.service.FechaHoraService;

@Controller
public class HomeController {

    private final FechaHoraService fechaHoraService;

    public HomeController(FechaHoraService fechaHoraService) {
        this.fechaHoraService = fechaHoraService;
    }

    @GetMapping("/home")
    public String inicio(Model model) {

        model.addAttribute(
                "hora",
                fechaHoraService.obtenerHora());

        model.addAttribute(
                "fecha",
                fechaHoraService.obtenerFecha());

        return "home";
    }
}