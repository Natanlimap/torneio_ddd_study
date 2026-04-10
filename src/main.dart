import 'application/torneio_service.dart';
import 'domain/torneio/torneio.dart';
import 'infra/db/in_memory_db.dart';
import 'infra/torneio/torneio_repository_impl.dart';

Future<void> main(List<String> args) async {
  final InMemoryDB<Torneio> db = InMemoryDB<Torneio>();
  final TorneioRepositoryImpl torneioRepository =
      TorneioRepositoryImpl(db); // Substitua null pelo banco de dados real
  final TorneioService torneioService =
      TorneioService(torneioRepository); // Substitua null pelo repositório real

  await torneioService.criarTorneio('Torneio de Judô');
  print('Torneio criado com sucesso!');
}
