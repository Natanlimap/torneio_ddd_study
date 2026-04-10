import 'unique_id.dart';

abstract class Entity {
  final UniqueId id;

  Entity({UniqueId? id}) : id = id ?? UniqueId.generate();

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Entity && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => '$runtimeType(id: $id)';
}
