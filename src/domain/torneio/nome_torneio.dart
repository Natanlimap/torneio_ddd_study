import '../shared/domain_exception.dart';
import '../shared/value_object.dart';

class NomeTorneio extends ValueObject<String> {
  @override
  final String value;

  NomeTorneio(this.value) {
    if (value.trim().isEmpty || value.trim().length < 3) {
      throw DomainException(
          'O nome do torneio deve conter pelo menos 3 caracteres');
    }
  }

  @override
  bool isValid() => value.trim().length >= 3;
}
