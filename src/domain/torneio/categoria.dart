import '../shared/entity.dart';

class Categoria extends Entity {
  String nome;
  int? idadeMinima;
  int? idadeMaxima;
  int? pesoMinimo;
  int? pesoMaximo;

  Categoria({
    required this.nome,
    super.id,
  });

  factory Categoria.create({
    required String nome,
  }) {
    return Categoria(
      nome: nome,
    );
  }

  bool get estaConfigurada =>
      idadeMinima != null &&
      idadeMaxima != null &&
      pesoMinimo != null &&
      pesoMaximo != null;

  void alterarNome(String nome) {
    this.nome = nome;
  }

  void definirPeso(int pesoMinimo, int pesoMaximo) {
    this.pesoMinimo = pesoMinimo;
    this.pesoMaximo = pesoMaximo;
  }

  void definirIdade(int idadeMinima, int idadeMaxima) {
    this.idadeMinima = idadeMinima;
    this.idadeMaxima = idadeMaxima;
  }
}
