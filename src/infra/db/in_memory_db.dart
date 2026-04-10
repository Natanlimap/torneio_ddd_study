import '../../domain/shared/domain_exception.dart';
import 'i_database.dart';

class InMemoryDB<T> implements IDatabase<T> {
  final Map<String, T> _storage = {};

  @override
  Future<void> insert(String id, T entity) async {
    if (_storage.containsKey(id)) {
      throw DomainException('Registro com id $id já existe');
    }
    _storage[id] = entity;
  }

  @override
  Future<T?> findById(String id) async {
    return _storage[id];
  }

  @override
  Future<List<T>> findAll() async {
    return _storage.values.toList();
  }

  @override
  Future<List<T>> findWhere(bool Function(T entity) predicate) async {
    return _storage.values.where(predicate).toList();
  }

  @override
  Future<void> update(String id, T Function(T current) updater) async {
    final current = _storage[id];
    if (current == null) {
      throw DomainException('Registro com id $id não encontrado');
    }
    _storage[id] = updater(current);
  }

  @override
  Future<void> delete(String id) async {
    if (!_storage.containsKey(id)) {
      throw DomainException('Registro com id $id não encontrado');
    }
    _storage.remove(id);
  }

  @override
  Future<bool> exists(String id) async {
    return _storage.containsKey(id);
  }
}
