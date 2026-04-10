import 'domain_exception.dart';
import 'value_object.dart';

enum FaixaEnum {
  branca,
  azul,
  roxa,
  marrom,
  preta,
}

class Faixa extends ValueObject<FaixaEnum> {
  @override
  final FaixaEnum value;

  Faixa(String value)
      : value = FaixaEnum.values.firstWhere(
          (faixa) => faixa.name == value,
          orElse: () => throw DomainException('Faixa inválida'),
        );

  @override
  bool isValid() => true;
}
