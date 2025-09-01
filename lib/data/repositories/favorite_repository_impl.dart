import 'package:rick_and_morty_api/data/datasources/favorite_local_data_source.dart';
import 'package:rick_and_morty_api/data/models/character_model.dart';
import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/domain/repository/favorite_repository.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteLocalDataSource localDataSource;

  FavoriteRepositoryImpl({required this.localDataSource});

  @override
  Future<List<CharacterEntity>> getFavorites(int page) async {
    final favorites = await localDataSource.getFavoritesFromCache();
    return favorites.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> toggleFavorite(CharacterEntity character) async {
    await localDataSource.toggleFavorite(CharacterModel.fromEntity(character));
  }

  @override
  Future<bool> isFavorite(int characterId) async {
    return await localDataSource.isFavorite(characterId);
  }
}
