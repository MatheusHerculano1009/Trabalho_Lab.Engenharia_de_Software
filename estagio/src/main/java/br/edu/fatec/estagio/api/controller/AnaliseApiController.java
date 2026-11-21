package br.edu.fatec.estagio.api.controller;

import java.time.LocalDate;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.function.Function;
import java.util.stream.Collectors;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import br.edu.fatec.estagio.model.Contrato;
import br.edu.fatec.estagio.model.Empresa;
import br.edu.fatec.estagio.model.Estagiario;
import br.edu.fatec.estagio.service.ContratoService;
import br.edu.fatec.estagio.service.EmpresaService;
import br.edu.fatec.estagio.service.EstagiarioService;

@RestController
@RequestMapping("/api/v1/analise")
public class AnaliseApiController {

    private static final String NAO_INFORMADO = "Não informado";

    private final EmpresaService empresaService;
    private final EstagiarioService estagiarioService;
    private final ContratoService contratoService;

    public AnaliseApiController(EmpresaService empresaService, EstagiarioService estagiarioService,
                                ContratoService contratoService) {
        this.empresaService = empresaService;
        this.estagiarioService = estagiarioService;
        this.contratoService = contratoService;
    }

    @GetMapping
    public Map<String, Object> analise() {
        List<Empresa> empresas = empresaService.listarTodas();
        List<Estagiario> estagiarios = estagiarioService.listarTodos();
        List<Contrato> contratos = contratoService.filtrar("", "");

        Map<String, Object> totais = new LinkedHashMap<>();
        totais.put("empresas", empresas.size());
        totais.put("estagiarios", estagiarios.size());
        totais.put("contratos", contratos.size());
        totais.put("contratosEmVigor", contarEmVigor(contratos));

        Map<String, Object> resposta = new LinkedHashMap<>();
        resposta.put("totais", totais);
        resposta.put("empresasPorArea", contar(empresas, Empresa::getAreaAtuacao));
        resposta.put("empresasPorCidade", contar(empresas, Empresa::getCidade));
        resposta.put("estagiariosPorCurso", contar(estagiarios, Estagiario::getCurso));
        resposta.put("estagiariosPorEscolaOrigem", contar(estagiarios, Estagiario::getEscolaOrigem));
        resposta.put("estagiariosPorFaixaRenda", contar(estagiarios, Estagiario::getFaixaRenda));
        resposta.put("estagiariosPorEtnia", contar(estagiarios, Estagiario::getEtnia));
        resposta.put("estagiariosPorGenero", contar(estagiarios, Estagiario::getGenero));
        resposta.put("estagiariosPorVezesVestibular", contar(estagiarios, e -> textoDe(e.getVezesVestibular())));
        resposta.put("contratosPorModalidade", contar(contratos, Contrato::getModalidade));
        resposta.put("contratosPorArea", contar(contratos, Contrato::getArea));
        return resposta;
    }

    // Conta quantos itens existem para cada valor do campo informado
    private <T> Map<String, Long> contar(List<T> itens, Function<T, String> campo) {
        return itens.stream().collect(Collectors.groupingBy(
                item -> valorOuPadrao(campo.apply(item)), TreeMap::new, Collectors.counting()));
    }

    private String valorOuPadrao(String valor) {
        if (valor == null || valor.isBlank()) {
            return NAO_INFORMADO;
        }
        return valor.trim();
    }

    private String textoDe(Integer numero) {
        if (numero == null) {
            return null;
        }
        return numero.toString();
    }

    // Em vigor: sem data de término, ou término de hoje em diante
    private long contarEmVigor(List<Contrato> contratos) {
        LocalDate hoje = LocalDate.now();
        long total = 0;
        for (Contrato contrato : contratos) {
            LocalDate termino = contrato.getTerminoContrato();
            if (termino == null || !termino.isBefore(hoje)) {
                total++;
            }
        }
        return total;
    }
}