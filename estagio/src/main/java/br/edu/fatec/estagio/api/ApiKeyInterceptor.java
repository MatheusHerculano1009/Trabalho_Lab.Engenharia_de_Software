package br.edu.fatec.estagio.api;

import java.util.HashSet;
import java.util.Set;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@Component
public class ApiKeyInterceptor implements HandlerInterceptor {

    private final Set<String> chavesValidas = new HashSet<>();

    public ApiKeyInterceptor(@Value("${estagio.api.keys:cco123}") String chaves) {
        for (String chave : chaves.split(",")) {
            if (!chave.isBlank()) {
                chavesValidas.add(chave.trim());
            }
        }
    }

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
            throws Exception {
        String apiKey = request.getHeader("X-API-KEY");

        if (apiKey == null || !chavesValidas.contains(apiKey)) {
            response.setStatus(HttpStatus.UNAUTHORIZED.value());
            response.setContentType("application/json;charset=UTF-8");
            response.getWriter().write(
                    "{\"status\":401,\"mensagem\":\"API Key inválida ou ausente. Envie o cabeçalho X-API-KEY.\"}");
            return false; 
        }
        return true;
    }
}