import '../../domain/atleta/atleta.dart';
import '../../domain/atleta/atleta_repository.dart';
import '../db/i_database.dart';

class AtletaRepositoryImpl implements IAtletaRepository {
  final IDatabase<Atleta> _db;

  AtletaRepositoryImpl(this._db);

  @override
  Future<void> atualizar(Atleta atleta) async {
    await _db.update(atleta.id.value, (_) => atleta);
  }

  @override
  Future<Atleta> criar(Atleta atleta) async {
    await _db.insert(atleta.id.value, atleta);
    return atleta;
  }

  @override
  Future<void> excluir(String id) async {
    await _db.delete(id);
  }

  @override
  Future<Atleta?> procurarPorId(String id) async {
    return await _db.findById(id);
  }

  @override
  Future<List<Atleta>> procurarTodos() async {
    return await _db.findAll();
  }
}
