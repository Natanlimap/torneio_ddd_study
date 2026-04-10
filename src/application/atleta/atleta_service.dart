import '../../domain/atleta/atleta.dart';
import '../../domain/atleta/atleta_repository.dart';

class AtletaService {
  IAtletaRepository atletaRepository;
  AtletaService(this.atletaRepository);

  Future<Atleta> criarAtleta({
    required String nome,
    required int idade,
    required int peso,
    required String faixa,
  }) async {
    // Criação do atleta
    final atleta = Atleta.criar(
      nome: nome,
      idade: idade,
      peso: peso,
      faixa: faixa,
    );
    // Persistência do atleta
    await atletaRepository.criar(atleta);

    return atleta;
  }
}
