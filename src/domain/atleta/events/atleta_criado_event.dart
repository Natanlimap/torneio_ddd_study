import '../../shared/domain_event.dart';

class AtletaCriadoEvent extends DomainEvent {
  final String atletaId;
  final String nome;
  final int idade;
  final int peso;
  final String faixa;

  AtletaCriadoEvent({
    required this.atletaId,
    required this.nome,
    required this.idade,
    required this.peso,
    required this.faixa,
  });
}
