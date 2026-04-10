import '../../domain/shared/domain_event.dart';
import '../../domain/torneio/torneio.dart';
import '../../domain/torneio/torneio_repository.dart';
import '../shared/application_exception.dart';

class TorneioService {
  ITorneioRepository torneioRepository;

  TorneioService(this.torneioRepository);

  Future<Torneio> criarTorneio(String nome) async {
    try {
      final Torneio torneio = Torneio.criar(nome);
      await torneioRepository.criar(torneio);
      return torneio;
    } catch (e) {
      // Tratar erros, como validação de nome vazio
      rethrow;
    }
  }

  Future<void> criarCategoria(String torneioId, String nomeCategoria) async {
    try {
      final Torneio? torneio = await torneioRepository.obterPorId(torneioId);
      if (torneio == null) {
        throw ApplicationException('Torneio não encontrado');
      }
      torneio.criarCategoria(nome: nomeCategoria);
      await torneioRepository.atualizar(torneio);

      for (DomainEvent event in torneio.domainEvents) {
        print('Evento publicado: ${event.runtimeType}');
      }
      torneio.clearDomainEvents();
    } catch (e) {
      // Tratar erros, como validação de nome vazio
      rethrow;
    }
  }
}
