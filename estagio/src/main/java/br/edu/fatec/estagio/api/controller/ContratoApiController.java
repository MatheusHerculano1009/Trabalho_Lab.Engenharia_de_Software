package br.edu.fatec.estagio.api.controller;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import br.edu.fatec.estagio.api.dto.ContratoResponse;
import br.edu.fatec.estagio.dto.ContratoDTO;
import br.edu.fatec.estagio.model.Contrato;
import br.edu.fatec.estagio.service.ContratoService;
import br.edu.fatec.estagio.service.EmpresaService;
import br.edu.fatec.estagio.service.EstagiarioService;
import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/v1/contratos")
public class ContratoApiController {

    private final ContratoService contratoService;
    private final EmpresaService empresaService;
    private final EstagiarioService estagiarioService;

    public ContratoApiController(ContratoService contratoService, EmpresaService empresaService,
                                 EstagiarioService estagiarioService) {
        this.contratoService = contratoService;
        this.empresaService = empresaService;
        this.estagiarioService = estagiarioService;
    }

    @GetMapping
    public List<ContratoResponse> listar(@RequestParam(required = false) String estagiario,
                                         @RequestParam(required = false) String empresa) {
        return contratoService.filtrar(estagiario, empresa).stream().map(ContratoResponse::from).toList();
    }

    @GetMapping("/{id}")
    public ContratoResponse buscar(@PathVariable Long id) {
        return ContratoResponse.from(buscarOuFalhar(id));
    }

    @PostMapping
    public ResponseEntity<ContratoResponse> criar(@Valid @RequestBody ContratoDTO dto) {
        dto.setId(null); // cadastro novo: ignora qualquer id enviado
        validarRegras(dto);
        Contrato salvo = contratoService.salvarContrato(dto);
        return ResponseEntity.status(HttpStatus.CREATED).body(ContratoResponse.from(salvo));
    }

    @PutMapping("/{id}")
    public ContratoResponse atualizar(@PathVariable Long id, @Valid @RequestBody ContratoDTO dto) {
        buscarOuFalhar(id);
        dto.setId(id); // o id vem sempre da URL
        validarRegras(dto);
        return ContratoResponse.from(contratoService.salvarContrato(dto));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deletar(@PathVariable Long id) {
        buscarOuFalhar(id);
        contratoService.deletarPorId(id);
        return ResponseEntity.noContent().build();
    }

    // Empresa e estagiário precisam existir; as datas precisam ser coerentes
    private void validarRegras(ContratoDTO dto) {
        if (empresaService.buscarPorId(dto.getEmpresaId()).isEmpty()) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Empresa não encontrada.");
        }
        if (estagiarioService.buscarPorId(dto.getEstagiarioId()).isEmpty()) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Estagiário não encontrado.");
        }
        String erroDatas = contratoService.validarDatas(dto);
        if (erroDatas != null) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, erroDatas);
        }
    }

    private Contrato buscarOuFalhar(Long id) {
        return contratoService.buscarPorId(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Contrato não encontrado."));
    }
}