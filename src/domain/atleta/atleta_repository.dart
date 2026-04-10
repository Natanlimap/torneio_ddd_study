import 'atleta.dart';

abstract interface class IAtletaRepository {
  Future<Atleta> criar(Atleta atleta);
  Future<Atleta?> procurarPorId(String id);
  Future<List<Atleta>> procurarTodos();
  Future<void> atualizar(Atleta atleta);
  Future<void> excluir(String id);
}
