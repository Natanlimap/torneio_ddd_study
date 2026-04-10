import '../domain/torneio/torneio.dart';
import '../domain/torneio/torneio_repository.dart';

class TorneioService {
  ITorneioRepository torneioRepository;

  TorneioService(this.torneioRepository);

  Future<void> criarTorneio(String nome) async {
    try {
      final Torneio torneio = Torneio.criar(nome);
      await torneioRepository.criar(torneio);
    } catch (e) {
      // Tratar erros, como validação de nome vazio
      rethrow;
    }
  }
}
