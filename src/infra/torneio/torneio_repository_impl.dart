import '../../domain/torneio/torneio.dart';
import '../../domain/torneio/torneio_repository.dart';
import '../db/i_database.dart';

class TorneioRepositoryImpl implements ITorneioRepository {
  @override
  Future<void> criar(Torneio torneio) async {
    await db.insert(torneio.id.value, torneio);
  }

  @override
  Future<Torneio?> obterPorId(String id) async {
    return db.findById(id);
  }

  @override
  Future<void> atualizar(Torneio torneio) async {
    await db.update(torneio.id.value, (_) => torneio);
  }

  @override
  // TODO: implement db
  IDatabase<Torneio> get db => throw UnimplementedError();
}
