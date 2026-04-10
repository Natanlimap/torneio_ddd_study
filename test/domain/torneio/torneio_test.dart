import 'package:test/test.dart';

import '../../../src/domain/shared/domain_exception.dart';
import '../../../src/domain/torneio/torneio.dart';

void main() {
  group('Torneio', () {
    test('Deve criar um torneio com nome válido', () {
      // Arrange
      final String nomeTorneio = 'Torneio de Judô';

      // Act
      final torneio = Torneio.criar(nomeTorneio);

      // Assert
      expect(torneio.nome.value, equals(nomeTorneio));
    });
    test('Não deve criar um torneio com nome inválido', () {
      // Arrange
      final String nomeTorneio = '';

      // Act & Assert
      expect(() => Torneio.criar(nomeTorneio), throwsA(isA<DomainException>()));
    });

    test('Não deve criar um torneio com nome muito curto', () {
      // Arrange
      final String nomeTorneio = 'JD';

      // Act & Assert
      expect(() => Torneio.criar(nomeTorneio), throwsA(isA<DomainException>()));
    });
  });
  group('Categoria', () {
    test('Deve criar uma categoria com nome válido', () {
      // Arrange
      final String nomeTorneio = 'Torneio de Judô';
      final String nomeCategoria = 'Categoria A';
      final torneio = Torneio.criar(nomeTorneio);

      // Act
      final categoria = torneio.criarCategoria(nome: nomeCategoria);

      // Assert
      expect(categoria.nome, equals(nomeCategoria));
    });

    test('Não deve criar uma categoria com nome vazio', () {
      // Arrange
      final String nomeTorneio = 'Torneio de Judô';
      final String nomeCategoria = '';
      final torneio = Torneio.criar(nomeTorneio);

      // Act & Assert
      expect(() => torneio.criarCategoria(nome: nomeCategoria),
          throwsA(isA<DomainException>()));
    });

    test('Não deve criar uma categoria com nome muito curto', () {
      // Arrange
      final String nomeTorneio = 'Torneio de Judô';
      final String nomeCategoria = 'A';
      final torneio = Torneio.criar(nomeTorneio);

      // Act & Assert
      expect(() => torneio.criarCategoria(nome: nomeCategoria),
          throwsA(isA<DomainException>()));
    });

    test('Deve alterar as informações da categoria', () {
      // Arrange
      final String nomeTorneio = 'Torneio de Judô';
      final String nomeCategoria = 'Categoria A';
      final String novaCategoria = 'Categoria B';
      final int idadeMinima = 10;
      final int idadeMaxima = 15;
      final int pesoMinimo = 30;
      final int pesoMaximo = 50;
      final torneio = Torneio.criar(nomeTorneio);
      final categoria = torneio.criarCategoria(nome: nomeCategoria);

      // Act
      torneio.alterarInformacoesCategoria(
        categoriaId: categoria.id.value,
        nome: novaCategoria,
        idadeMinima: idadeMinima,
        idadeMaxima: idadeMaxima,
        pesoMinimo: pesoMinimo,
        pesoMaximo: pesoMaximo,
      );

      // Assert
      expect(categoria.nome, equals(novaCategoria));
      expect(categoria.faixaIdade?.value.$1.value, equals(idadeMinima));
      expect(categoria.faixaIdade?.value.$2.value, equals(idadeMaxima));
      expect(categoria.faixaPeso?.value.$1.value, equals(pesoMinimo));
      expect(categoria.faixaPeso?.value.$2.value, equals(pesoMaximo));
    });

    test('Não deve alterar as informações da categoria com idade inválida', () {
      // Arrange
      final String nomeTorneio = 'Torneio de Judô';
      final String nomeCategoria = 'Categoria A';
      final int idadeMinima = 15;
      final int idadeMaxima = 10; // Idade máxima menor que a mínima
      final torneio = Torneio.criar(nomeTorneio);
      final categoria = torneio.criarCategoria(nome: nomeCategoria);

      // Act & Assert
      expect(
          () => torneio.alterarInformacoesCategoria(
                categoriaId: categoria.id.value,
                idadeMinima: idadeMinima,
                idadeMaxima: idadeMaxima,
              ),
          throwsA(isA<DomainException>()));
    });

    test('Não deve alterar as informações da categoria com peso inválido', () {
      // Arrange
      final String nomeTorneio = 'Torneio de Judô';
      final String nomeCategoria = 'Categoria A';
      final int pesoMinimo = 50;
      final int pesoMaximo = 30; // Peso máximo menor que o mínimo
      final torneio = Torneio.criar(nomeTorneio);
      final categoria = torneio.criarCategoria(nome: nomeCategoria);

      // Act & Assert
      expect(
          () => torneio.alterarInformacoesCategoria(
                categoriaId: categoria.id.value,
                pesoMinimo: pesoMinimo,
                pesoMaximo: pesoMaximo,
              ),
          throwsA(isA<DomainException>()));
    });
  });
}
