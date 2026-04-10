import '../shared/domain_exception.dart';
import '../shared/value_object.dart';

class NomeAtleta extends ValueObject<String> {
  @override
  final String value;

  NomeAtleta(this.value) {
    if (value.trim().isEmpty || value.trim().length < 3) {
      throw DomainException(
          'O nome do atleta deve conter pelo menos 3 caracteres');
    }
  }

  @override
  bool isValid() => value.trim().length >= 3;
}
