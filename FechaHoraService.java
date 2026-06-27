package com.cibertec.GestionDeDelivery.service;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;

import org.springframework.stereotype.Service;

@Service
public class FechaHoraService {

    public String obtenerHora() {
        return LocalTime.now()
                .format(DateTimeFormatter.ofPattern("HH:mm:ss"));
    }

    public String obtenerFecha() {
        return LocalDate.now()
                .format(DateTimeFormatter.ofPattern("dd/MM/yyyy"));
    }
}