package br.edu.fatec.estagio.controller;

import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import br.edu.fatec.estagio.service.AnaliseService;

@Controller
public class AnaliseController {

    private final AnaliseService analiseService;

    public AnaliseController(AnaliseService analiseService) {
        this.analiseService = analiseService;
    }

    // Tela de análise: http://localhost:8080/analise
    @GetMapping("/analise")
    public String analise(Model model) {
        Map<String, Object> analise = analiseService.gerar();
        model.addAttribute("analise", analise);
        return "analise";
    }
}