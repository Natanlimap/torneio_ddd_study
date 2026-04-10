import '../../shared/domain_event.dart';

class TorneioCriadoEvent extends DomainEvent {
  final String torneioId;
  final String nomeTorneio;

  TorneioCriadoEvent({
    required this.torneioId,
    required this.nomeTorneio,
  });
}
