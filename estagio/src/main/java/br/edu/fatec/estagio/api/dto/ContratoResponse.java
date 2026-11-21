package br.edu.fatec.estagio.api.dto;

import java.time.LocalDate;

import br.edu.fatec.estagio.model.Contrato;


public record ContratoResponse(Long id, Long empresaId, String empresa, Long estagiarioId, String estagiario,
        String ra, LocalDate inicioContrato, LocalDate terminoContrato, long duracaoMeses, int cargaHoraria,
        String area, String cargo, String funcao, String modalidade, String supervisor, String cargoSupervisor) {

    public static ContratoResponse from(Contrato c) {
        return new ContratoResponse(c.getId(), c.getEmpresa().getId(), c.getEmpresa().getNomeEmpresa(),
                c.getEstagiario().getId(), c.getEstagiario().getNome(), c.getEstagiario().getRa(),
                c.getInicioContrato(), c.getTerminoContrato(), c.getDuracaoMeses(), c.getCargaHoraria(),
                c.getArea(), c.getCargo(), c.getFuncao(), c.getModalidade(), c.getSupervisor(),
                c.getCargoSupervisor());
    }
}