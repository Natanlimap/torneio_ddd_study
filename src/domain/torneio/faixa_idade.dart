import '../shared/idade.dart';
import '../shared/domain_exception.dart';
import '../shared/value_object.dart';

class FaixaIdade extends ValueObject<(Idade, Idade)> {
  @override
  final (Idade, Idade) value;

  FaixaIdade(Idade idadeMinima, Idade idadeMaxima)
      : value = (idadeMinima, idadeMaxima) {
    if (value.$1.value > value.$2.value) {
      throw DomainException(
          'A idade mínima deve ser menor ou igual à idade máxima');
    }
  }

  @override
  bool isValid() =>
      value.$1.value >= 0 &&
      value.$2.value >= 0 &&
      value.$1.value <= value.$2.value;
}
