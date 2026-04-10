import '../shared/idade.dart';
import '../shared/domain_exception.dart';
import '../shared/entity.dart';
import 'faixa_idade.dart';
import 'faixa_peso.dart';

class Categoria extends Entity {
  String nome;
  FaixaIdade? faixaIdade;
  FaixaPeso? faixaPeso;

  Categoria({
    required this.nome,
    super.id,
  }) {
    if (nome.trim().isEmpty) {
      throw DomainException('O nome da categoria não pode ser vazio');
    }
    if (nome.trim().length < 3) {
      throw DomainException(
          'O nome da categoria deve conter pelo menos 3 caracteres');
    }
  }

  bool get estaConfigurada => faixaIdade != null && faixaPeso != null;

  void alterarNome(String nome) {
    if (nome.trim().isEmpty) {
      throw DomainException('O nome da categoria não pode ser vazio');
    }
    if (nome.trim().length < 3) {
      throw DomainException(
          'O nome da categoria deve conter pelo menos 3 caracteres');
    }
    this.nome = nome;
  }

  void definirPeso(int pesoMinimo, int pesoMaximo) {
    faixaPeso = FaixaPeso(pesoMinimo, pesoMaximo);
  }

  void definirIdade(int idadeMinima, int idadeMaxima) {
    faixaIdade = FaixaIdade(Idade(idadeMinima), Idade(idadeMaxima));
  }
}
