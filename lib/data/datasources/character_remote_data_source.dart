import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:rick_and_morty_api/data/models/character_model.dart';

abstract class CharacterRemoteDataSource {
  Future<List<CharacterModel>> getAllCharacters(int page);
  Future<List<CharacterModel>> searchCharacter(String query);
}

class CharacterRemoteDataSourceImpl implements CharacterRemoteDataSource {
  final http.Client client;

  CharacterRemoteDataSourceImpl({required this.client});

  @override
  Future<List<CharacterModel>> getAllCharacters(int page) =>
      _getCharacterFromUrl(
        'https://rickandmortyapi.com/api/character/?page=$page',
      );

  @override
  Future<List<CharacterModel>> searchCharacter(String query) =>
      _getCharacterFromUrl(
        'https://rickandmortyapi.com/api/character/?name=$query',
      );

  Future<List<CharacterModel>> _getCharacterFromUrl(String url) async {
    print('Fetching characters from: $url');
    final response = await client.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final characters = json.decode(response.body);
      return (characters['results'] as List)
          .map((character) => CharacterModel.fromJson(character))
          .toList();
    } else {
      throw Exception('Failed to load characters');
    }
  }
}
