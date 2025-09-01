import 'dart:convert';

import 'package:rick_and_morty_api/core/constants.dart';
import 'package:rick_and_morty_api/core/failure.dart';
import 'package:rick_and_morty_api/data/models/character_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class FavoriteLocalDataSource {
  Future<List<CharacterModel>> getFavoritesFromCache();
  Future<void> toggleFavorite(CharacterModel character);
  Future<bool> isFavorite(int characterId);
}

class FavoriteLocalDataSourceImpl implements FavoriteLocalDataSource {
  final SharedPreferences sharedPreferences;

  FavoriteLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<CharacterModel>> getFavoritesFromCache() async {
    final jsonFavoritesList = sharedPreferences.getStringList(
      CACHED_FAVORITES_LIST,
    );

    if (jsonFavoritesList != null && jsonFavoritesList.isNotEmpty) {
      try {
        return Future.value(
          jsonFavoritesList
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
  Future<bool> isFavorite(int characterId) async {
    try {
      final List<CharacterModel> favorites = await getFavoritesFromCache();
      return favorites.any((character) => character.id == characterId);
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> toggleFavorite(CharacterModel character) async {
    final List<CharacterModel> currentFavorites = await getFavoritesFromCache();

    bool isCurrentlyFavorite = await isFavorite(character.id);

    if (isCurrentlyFavorite) {
      currentFavorites.removeWhere((ch) => ch.id == character.id);
    } else {
      currentFavorites.add(character);
    }

    final List<String> jsonCharactersList =
        currentFavorites
            .map((character) => json.encode(character.toJson()))
            .toList();

    await sharedPreferences.setStringList(
      CACHED_FAVORITES_LIST,
      jsonCharactersList,
    );
  }
}
