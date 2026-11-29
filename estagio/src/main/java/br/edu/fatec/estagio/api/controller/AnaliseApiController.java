package br.edu.fatec.estagio.api.controller;

import java.util.Map;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import br.edu.fatec.estagio.service.AnaliseService;

@RestController
@RequestMapping("/api/v1/analise")
public class AnaliseApiController {

    private final AnaliseService analiseService;

    public AnaliseApiController(AnaliseService analiseService) {
        this.analiseService = analiseService;
    }

    
    @GetMapping
    public Map<String, Object> analise() {
        return analiseService.gerar();
    }
}