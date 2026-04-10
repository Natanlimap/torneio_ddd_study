abstract interface class IDatabase<T> {
  Future<void> insert(String id, T entity);
  Future<T?> findById(String id);
  Future<List<T>> findAll();
  Future<List<T>> findWhere(bool Function(T entity) predicate);
  Future<void> update(String id, T Function(T current) updater);
  Future<void> delete(String id);
  Future<bool> exists(String id);
}
