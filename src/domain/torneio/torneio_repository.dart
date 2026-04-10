import '../../infra/db/i_database.dart';
import 'torneio.dart';

abstract interface class ITorneioRepository {
  final IDatabase<Torneio> db;
  Future<void> criar(Torneio torneio);
  Future<Torneio?> obterPorId(String id);
  Future<void> atualizar(Torneio torneio);
}
