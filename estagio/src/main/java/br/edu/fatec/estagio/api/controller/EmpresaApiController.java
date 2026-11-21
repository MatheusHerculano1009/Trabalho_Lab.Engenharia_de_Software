package br.edu.fatec.estagio.api.controller;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import br.edu.fatec.estagio.api.dto.EmpresaResponse;
import br.edu.fatec.estagio.dto.EmpresaDTO;
import br.edu.fatec.estagio.model.Empresa;
import br.edu.fatec.estagio.service.EmpresaService;
import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/v1/empresas")
public class EmpresaApiController {

    private final EmpresaService empresaService;

    public EmpresaApiController(EmpresaService empresaService) {
        this.empresaService = empresaService;
    }

    @GetMapping
    public List<EmpresaResponse> listar(@RequestParam(required = false) String nome) {
        List<Empresa> empresas;
        if (nome == null || nome.isBlank()) {
            empresas = empresaService.listarTodas();
        } else {
            empresas = empresaService.buscarPorNome(nome.trim());
        }
        return empresas.stream().map(EmpresaResponse::from).toList();
    }

    @GetMapping("/{id}")
    public EmpresaResponse buscar(@PathVariable Long id) {
        return EmpresaResponse.from(buscarOuFalhar(id));
    }

    @PostMapping
    public ResponseEntity<EmpresaResponse> criar(@Valid @RequestBody EmpresaDTO dto) {
        dto.setId(null); // cadastro novo: ignora qualquer id enviado
        verificarCnpjDuplicado(dto);
        Empresa salva = empresaService.salvarEmpresa(dto);
        return ResponseEntity.status(HttpStatus.CREATED).body(EmpresaResponse.from(salva));
    }

    @PutMapping("/{id}")
    public EmpresaResponse atualizar(@PathVariable Long id, @Valid @RequestBody EmpresaDTO dto) {
        buscarOuFalhar(id);
        dto.setId(id); // o id vem sempre da URL
        verificarCnpjDuplicado(dto);
        return EmpresaResponse.from(empresaService.salvarEmpresa(dto));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deletar(@PathVariable Long id) {
        buscarOuFalhar(id);
        boolean deletada = empresaService.deletarPorId(id);
        if (!deletada) {
            throw new ResponseStatusException(HttpStatus.CONFLICT,
                    "Não é possível excluir esta empresa pois existem contratos vinculados a ela.");
        }
        return ResponseEntity.noContent().build();
    }

    private Empresa buscarOuFalhar(Long id) {
        return empresaService.buscarPorId(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Empresa não encontrada."));
    }

    // Reaproveita a regra de CNPJ duplicado que já existe no service
    private void verificarCnpjDuplicado(EmpresaDTO dto) {
        String erro = empresaService.validarCnpjDuplicado(dto);
        if (erro != null) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, erro);
        }
    }
}