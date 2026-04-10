import '../shared/domain_exception.dart';
import '../shared/peso.dart';
import '../shared/value_object.dart';

class FaixaPeso extends ValueObject<(Peso, Peso)> {
  @override
  final (Peso, Peso) value;

  FaixaPeso(int pesoMinimo, int pesoMaximo)
      : value = (Peso(pesoMinimo), Peso(pesoMaximo)) {
    if (pesoMinimo > pesoMaximo) {
      throw DomainException(
          'O peso mínimo não pode ser maior que o peso máximo');
    }
  }

  @override
  bool isValid() =>
      value.$1.value >= 0 &&
      value.$2.value >= 0 &&
      value.$1.value <= value.$2.value;
}
