import '../shared/agreggate_root.dart';
import '../shared/faixa.dart';
import '../shared/idade.dart';
import '../shared/peso.dart';
import 'events/atleta_criado_event.dart';
import 'nome_atleta.dart';

class Atleta extends AggregateRoot {
  NomeAtleta nome;
  Faixa faixa;
  Idade idade;
  Peso peso;

  Atleta({
    required this.nome,
    required this.faixa,
    required this.idade,
    required this.peso,
    super.id,
  });

  factory Atleta.criar({
    required String nome,
    required String faixa,
    required int idade,
    required int peso,
  }) {
    final atleta = Atleta(
      nome: NomeAtleta(nome),
      faixa: Faixa(faixa),
      idade: Idade(idade),
      peso: Peso(peso),
    );

    atleta.addDomainEvent(AtletaCriadoEvent(
      atletaId: atleta.id.value,
      nome: atleta.nome.value,
      idade: atleta.idade.value,
      peso: atleta.peso.value,
      faixa: atleta.faixa.value.name,
    ));
    return atleta;
  }

  void alterarFaixa(Faixa novaFaixa) {
    faixa = novaFaixa;
  }

  void alterarIdade(Idade novaIdade) {
    idade = novaIdade;
  }

  void alterarPeso(Peso novoPeso) {
    peso = novoPeso;
  }

  void alterarNome(NomeAtleta novoNome) {
    nome = novoNome;
  }
}
