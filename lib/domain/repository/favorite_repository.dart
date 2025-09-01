import 'package:rick_and_morty_api/domain/entites/character_entity.dart';

abstract class FavoriteRepository {
  Future<List<CharacterEntity>> getFavorites(int page);
  Future<void> toggleFavorite(CharacterEntity character);
  Future<bool> isFavorite(int characterId);
}
