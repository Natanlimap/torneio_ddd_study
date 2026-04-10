import 'torneio.dart';

abstract interface class ITorneioRepository {
  Future<void> criar(Torneio torneio);
  Future<Torneio?> obterPorId(String id);
  Future<void> atualizar(Torneio torneio);
  Future<void> excluir(String id);
}
