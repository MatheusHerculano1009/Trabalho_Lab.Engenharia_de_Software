package br.edu.fatec.estagio.api.dto;

import java.util.Map;


public record ApiError(int status, String mensagem, Map<String, String> campos) {
}