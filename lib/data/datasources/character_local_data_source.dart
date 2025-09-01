import 'dart:convert';

import 'package:rick_and_morty_api/core/constants.dart';
import 'package:rick_and_morty_api/core/failure.dart';
import 'package:rick_and_morty_api/data/models/character_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class CharacterLocalDataSource {
  Future<List<CharacterModel>> getCharactersFromCache();
  Future<void> charactersToCache(List<CharacterModel> characters);
}

class CharacterLocalDataSourceImpl implements CharacterLocalDataSource {
  final SharedPreferences sharedPreferences;

  CharacterLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<CharacterModel>> getCharactersFromCache() async {
    final jsonCharactersList = sharedPreferences.getStringList(
      CACHED_CHARACTERS_LIST,
    );
    if (jsonCharactersList != null && jsonCharactersList.isNotEmpty) {
      try {
        return Future.value(
          jsonCharactersList
              .map(
                (character) => CharacterModel.fromJson(json.decode(character)),
              )
              .toList(),
        );
      } catch (e) {
        throw CacheFailure();
      }
    } else {
      return Future.value([]);
    }
  }

  @override
  Future<void> charactersToCache(List<CharacterModel> characters) async {
    final List<String> jsonCharactersList =
        characters.map((character) => json.encode(character.toJson())).toList();

    await sharedPreferences.setStringList(
      CACHED_CHARACTERS_LIST,
      jsonCharactersList,
    );
    print('Characters to write cache: ${jsonCharactersList.length}');
  }
}
