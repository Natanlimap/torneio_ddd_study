import '../shared/agreggate_root.dart';
import '../shared/domain_exception.dart';
import '../shared/unique_id.dart';
import 'categoria.dart';
import 'events/categoria_criada_event.dart';
import 'events/torneio_criado_event.dart';
import 'nome_torneio.dart';

class Torneio extends AggregateRoot {
  final NomeTorneio nome;
  final List<Categoria> categorias;

  Torneio({
    required this.nome,
    required this.categorias,
    super.id,
  });

  factory Torneio.criar(String nome) {
    final torneio = Torneio(
      categorias: [],
      nome: NomeTorneio(nome),
    );
    torneio.addDomainEvent(TorneioCriadoEvent(
      torneioId: torneio.id.value,
      nomeTorneio: nome,
    ));
    return torneio;
  }

  Categoria criarCategoria({
    required String nome,
  }) {
    final Categoria categoria = Categoria(nome: nome);
    categorias.add(categoria);
    addDomainEvent(CategoriaCriadaEvent(
      torneioId: id.value,
      categoriaId: categoria.id.value,
      nomeCategoria: nome,
    ));
    return categoria;
  }

  void alterarInformacoesCategoria({
    required String categoriaId,
    String? nome,
    int? idadeMinima,
    int? idadeMaxima,
    int? pesoMinimo,
    int? pesoMaximo,
  }) {
    final Categoria categoria = categorias.firstWhere(
        (c) => c.id == UniqueId.fromString(categoriaId),
        orElse: () => throw DomainException('Categoria não encontrada'));

    if (nome != null) {
      categoria.alterarNome(nome);
    }
    if (idadeMinima != null && idadeMaxima != null) {
      categoria.definirIdade(idadeMinima, idadeMaxima);
    }
    if (pesoMinimo != null && pesoMaximo != null) {
      categoria.definirPeso(pesoMinimo, pesoMaximo);
    }
  }
}
