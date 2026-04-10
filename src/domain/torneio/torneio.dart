import '../shared/agreggate_root.dart';
import '../shared/domain_exception.dart';
import '../shared/unique_id.dart';
import 'categoria.dart';

class Torneio extends AggregateRoot {
  final String nome;
  final List<Categoria> categorias;

  Torneio({
    required this.nome,
    required this.categorias,
    super.id,
  });

  factory Torneio.criar(String nome) {
    if (nome.trim().length < 3) {
      throw DomainException(
          'O nome do torneio deve conter pelo menos 3 caracteres');
    }
    return Torneio(
      categorias: [],
      nome: nome,
    );
  }

  void criarCategoria({
    required String nome,
  }) {
    final Categoria categoria = Categoria.create(nome: nome);
    categorias.add(categoria);
  }

  void alterarInformacoesCategoria({
    required String categoriaId,
    String? nome,
    int? idadeMinima,
    int? idadeMaxima,
    int? pesoMinimo,
    int? pesoMaximo,
  }) {
    if ((idadeMinima != null) != (idadeMaxima != null)) {
      throw DomainException(
          'idadeMinima e idadeMaxima devem ser informados juntos');
    }
    if ((pesoMinimo != null) != (pesoMaximo != null)) {
      throw DomainException(
          'pesoMinimo e pesoMaximo devem ser informados juntos');
    }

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
