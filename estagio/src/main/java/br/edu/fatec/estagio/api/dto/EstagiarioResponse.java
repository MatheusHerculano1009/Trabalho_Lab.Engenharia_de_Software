package br.edu.fatec.estagio.api.dto;

import br.edu.fatec.estagio.model.Estagiario;


public record EstagiarioResponse(Long id, String nome, String ra, String telefone, String email, String curso,
        String semestre, Integer periodo, String turno, String escolaOrigem, String enderecoEscola,
        Integer vezesVestibular, String faixaRenda, String etnia, String genero) {

    public static EstagiarioResponse from(Estagiario e) {
        return new EstagiarioResponse(e.getId(), e.getNome(), e.getRa(), e.getTelefone(), e.getEmail(),
                e.getCurso(), e.getSemestre(), e.getPeriodo(), e.getTurno(), e.getEscolaOrigem(),
                e.getEnderecoEscola(), e.getVezesVestibular(), e.getFaixaRenda(), e.getEtnia(), e.getGenero());
    }
}