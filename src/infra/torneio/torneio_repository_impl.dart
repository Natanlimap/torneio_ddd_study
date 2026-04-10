import '../../domain/torneio/torneio.dart';
import '../../domain/torneio/torneio_repository.dart';
import '../db/i_database.dart';

class TorneioRepositoryImpl implements ITorneioRepository {
  final IDatabase<Torneio> _db;

  TorneioRepositoryImpl(this._db);

  @override
  Future<void> criar(Torneio torneio) async {
    await _db.insert(torneio.id.value, torneio);
  }

  @override
  Future<Torneio?> obterPorId(String id) async {
    return _db.findById(id);
  }

  @override
  Future<void> atualizar(Torneio torneio) async {
    await _db.update(torneio.id.value, (_) => torneio);
  }

  @override
  Future<void> excluir(String id) async {
    await _db.delete(id);
  }
}
