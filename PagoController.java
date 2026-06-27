package com.cibertec.GestionDeDelivery.controller;

import java.util.Date;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.cibertec.GestionDeDelivery.entity.Pago;
import com.cibertec.GestionDeDelivery.entity.Pedido;
import com.cibertec.GestionDeDelivery.service.PagoService;
import com.cibertec.GestionDeDelivery.service.PedidoService;

@Controller
@RequestMapping("/pago")
public class PagoController {

    private final PagoService pagoService;
    private final PedidoService pedidoService;

    public PagoController(
            PagoService pagoService,
            PedidoService pedidoService) {

        this.pagoService = pagoService;
        this.pedidoService = pedidoService;
    }

    @PostMapping("/registrar")
    public String registrar(
            @RequestParam Integer idPedido,
            @RequestParam Double monto,
            @RequestParam String metodo)  {

        Pedido pedido = pedidoService.buscar(idPedido);

        if (pedido == null) {
            throw new IllegalStateException(
                    "No se encontró el pedido con id=" + idPedido);
        }

        Pago pago = new Pago();

        pago.setPedido(pedido);
        pago.setMetodo(metodo);
        pago.setMonto(monto);
        pago.setEstado("CONFIRMADO");
        pago.setFechaPago(new Date());

        pagoService.guardar(pago);

        pedido.setEstadoPedido("PAGADO");
        pedido.setTotalPedido(monto);

        pedidoService.guardar(pedido);

        return "redirect:/comprobante/generar/" + idPedido;
    }

    @GetMapping("/pagos")
    public String listarPagos(Model model){

        model.addAttribute(
                "listaPagos",
                pagoService.listar());

        return "pago/listar";
    }
}