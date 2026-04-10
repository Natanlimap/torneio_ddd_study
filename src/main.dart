import 'application/atleta/atleta_service.dart';
import 'application/torneio/torneio_service.dart';
import 'domain/atleta/atleta.dart';
import 'domain/torneio/torneio.dart';
import 'infra/atleta/atleta_repository_impl.dart';
import 'infra/db/in_memory_db.dart';
import 'infra/torneio/torneio_repository_impl.dart';

Future<void> main(List<String> args) async {
  final InMemoryDB<Torneio> db = InMemoryDB<Torneio>();
  final TorneioRepositoryImpl torneioRepository =
      TorneioRepositoryImpl(db); // Substitua null pelo banco de dados real
  final TorneioService torneioService =
      TorneioService(torneioRepository); // Substitua null pelo repositório real

  final Torneio torneio = await torneioService.criarTorneio('Torneio de Judô');
  print('Torneio criado com sucesso!');

  await torneioService.criarCategoria(
      torneio.id.value, 'teste'); // Teste de validação de nome vazio

  print('Atleta criado com sucesso!');
  final InMemoryDB<Atleta> atletaDb = InMemoryDB<Atleta>();
  final AtletaRepositoryImpl atletaRepository = AtletaRepositoryImpl(atletaDb);
  final atletaService = AtletaService(atletaRepository);

  final atleta = await atletaService.criarAtleta(
    nome: 'Atleta Teste',
    idade: 25,
    peso: 70,
    faixa: 'preta',
  );
  print(
      'Atleta criado: ${atleta.nome}, Idade: ${atleta.idade}, Peso: ${atleta.peso}, Faixa: ${atleta.faixa.value}');
}
