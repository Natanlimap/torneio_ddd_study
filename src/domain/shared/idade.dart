import 'domain_exception.dart';
import 'value_object.dart';

class Idade extends ValueObject<int> {
  @override
  final int value;

  Idade(this.value) {
    if (value < 0) {
      throw DomainException('A idade deve ser um número positivo');
    }
    if (value > 120) {
      throw DomainException('A idade deve ser menor ou igual a 120 anos');
    }
  }

  @override
  bool isValid() => value >= 0 && value <= 120;
}
