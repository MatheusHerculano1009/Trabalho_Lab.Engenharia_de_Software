package br.edu.fatec.estagio.api.dto;

import br.edu.fatec.estagio.model.Empresa;


public record EmpresaResponse(Long id, String nomeEmpresa, String cnpj, String areaAtuacao, String cidade,
        String cep, String email, String site, String telefone, String nomeContato, String cargoContato,
        String areaDepartamento, String linkedin) {

    public static EmpresaResponse from(Empresa e) {
        return new EmpresaResponse(e.getId(), e.getNomeEmpresa(), e.getCnpj(), e.getAreaAtuacao(), e.getCidade(),
                e.getCep(), e.getEmail(), e.getSite(), e.getTelefone(), e.getNomeContato(), e.getCargoContato(),
                e.getAreaDepartamento(), e.getLinkedin());
    }
}