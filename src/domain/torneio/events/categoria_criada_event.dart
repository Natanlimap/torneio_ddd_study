import '../../shared/domain_event.dart';

class CategoriaCriadaEvent extends DomainEvent {
  final String torneioId;
  final String categoriaId;
  final String nomeCategoria;

  CategoriaCriadaEvent({
    required this.torneioId,
    required this.categoriaId,
    required this.nomeCategoria,
  });
}
