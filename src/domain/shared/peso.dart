import 'domain_exception.dart';
import 'value_object.dart';

class Peso extends ValueObject<int> {
  @override
  final int value;

  Peso(this.value) {
    if (value <= 0) {
      throw DomainException('O peso deve ser um número positivo');
    }
  }

  @override
  bool isValid() => value > 0;
}
