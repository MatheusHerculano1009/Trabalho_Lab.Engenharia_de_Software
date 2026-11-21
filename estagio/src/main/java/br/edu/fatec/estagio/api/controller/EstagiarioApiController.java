package br.edu.fatec.estagio.api.controller;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import br.edu.fatec.estagio.api.dto.EstagiarioResponse;
import br.edu.fatec.estagio.dto.EstagiarioDTO;
import br.edu.fatec.estagio.model.Estagiario;
import br.edu.fatec.estagio.service.EstagiarioService;
import jakarta.validation.Valid;


@RestController
@RequestMapping("/api/v1/estagiarios")
public class EstagiarioApiController {

    private final EstagiarioService estagiarioService;

    public EstagiarioApiController(EstagiarioService estagiarioService) {
        this.estagiarioService = estagiarioService;
    }

    @GetMapping
    public List<EstagiarioResponse> listar(@RequestParam(required = false) String ra,
                                           @RequestParam(required = false) String nome,
                                           @RequestParam(required = false) String curso) {
        return estagiarioService.filtrar(ra, nome, curso).stream().map(EstagiarioResponse::from).toList();
    }

    @GetMapping("/{id}")
    public EstagiarioResponse buscar(@PathVariable Long id) {
        return EstagiarioResponse.from(buscarOuFalhar(id));
    }

    @GetMapping("/ra/{ra}")
    public EstagiarioResponse buscarPorRa(@PathVariable String ra) {
        Estagiario estagiario = estagiarioService.buscarPorRa(ra)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Estagiário não encontrado."));
        return EstagiarioResponse.from(estagiario);
    }

    @PostMapping
    public ResponseEntity<EstagiarioResponse> criar(@Valid @RequestBody EstagiarioDTO dto) {
        dto.setId(null); // cadastro novo: ignora qualquer id enviado
        String erro = estagiarioService.validarRaDuplicado(dto);
        if (erro != null) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, erro);
        }
        Estagiario salvo = estagiarioService.salvarEstagiario(dto);
        return ResponseEntity.status(HttpStatus.CREATED).body(EstagiarioResponse.from(salvo));
    }

    @PutMapping("/{id}")
    public EstagiarioResponse atualizar(@PathVariable Long id, @Valid @RequestBody EstagiarioDTO dto) {
        Estagiario existente = buscarOuFalhar(id);

        // Mesma regra da tela: o RA identifica o aluno e não pode ser alterado
        if (!existente.getRa().equals(dto.getRa().trim())) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "O RA não pode ser alterado.");
        }
        dto.setId(id); // o id vem sempre da URL
        return EstagiarioResponse.from(estagiarioService.salvarEstagiario(dto));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deletar(@PathVariable Long id) {
        buscarOuFalhar(id);
        boolean deletado = estagiarioService.deletarPorId(id);
        if (!deletado) {
            throw new ResponseStatusException(HttpStatus.CONFLICT,
                    "Não é possível excluir este estagiário pois existem contratos vinculados a ele.");
        }
        return ResponseEntity.noContent().build();
    }

    private Estagiario buscarOuFalhar(Long id) {
        return estagiarioService.buscarPorId(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Estagiário não encontrado."));
    }
}