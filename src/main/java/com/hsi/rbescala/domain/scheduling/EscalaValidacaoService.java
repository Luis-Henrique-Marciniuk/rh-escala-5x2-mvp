package com.hsi.rbescala.domain.scheduling;

import org.springframework.stereotype.Service;

import java.time.Duration;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Service
public class EscalaValidacaoService {

    public record Turno(LocalDateTime inicio, LocalDateTime fim) {}

    public List<String> validarTurnos(List<Turno> turnosOrdenados, int interjornadaMinHoras) {
        List<String> bloqueios = new ArrayList<>();
        for (int i = 1; i < turnosOrdenados.size(); i++) {
            Turno anterior = turnosOrdenados.get(i - 1);
            Turno atual = turnosOrdenados.get(i);

            if (atual.inicio().isBefore(anterior.fim())) {
                bloqueios.add("Sobreposição de turnos entre " + anterior.fim() + " e " + atual.inicio());
                continue;
            }

            long horasDescanso = Duration.between(anterior.fim(), atual.inicio()).toHours();
            if (horasDescanso < interjornadaMinHoras) {
                bloqueios.add("Interjornada insuficiente (" + horasDescanso + "h < " + interjornadaMinHoras + "h)");
            }
        }
        return bloqueios;
    }
}
