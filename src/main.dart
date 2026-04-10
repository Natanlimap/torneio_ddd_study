import 'application/torneio_service.dart';
import 'domain/torneio/torneio.dart';
import 'infra/db/in_memory_db.dart';
import 'infra/torneio/torneio_repository_impl.dart';

void main(List<String> args) {
  final InMemoryDB db = InMemoryDB<Torneio>();
  final TorneioRepositoryImpl torneioRepository =
      TorneioRepositoryImpl(); // Substitua null pelo banco de dados real
  final TorneioService torneioService =
      TorneioService(torneioRepository); // Substitua null pelo repositório real
}
