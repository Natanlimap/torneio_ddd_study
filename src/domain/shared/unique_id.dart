import 'package:uuid/uuid.dart';

import 'domain_exception.dart';

class UniqueId {
  final String value;

  UniqueId._internal(this.value);

  factory UniqueId.generate() {
    return UniqueId._internal(const Uuid().v4());
  }

  factory UniqueId.fromString(String id) {
    if (id.isEmpty) {
      throw DomainException('UniqueId cannot be empty');
    }
    return UniqueId._internal(id);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is UniqueId && value == other.value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}
