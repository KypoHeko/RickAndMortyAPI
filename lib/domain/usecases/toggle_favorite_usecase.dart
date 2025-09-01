import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/domain/repository/favorite_repository.dart';

class ToggleFavoriteUseCase {
  final FavoriteRepository favoriteRepository;

  ToggleFavoriteUseCase(this.favoriteRepository);

  Future<void> call(ToggleFavoriteParams params) async {
    return await favoriteRepository.toggleFavorite(params.character);
  }
}

class ToggleFavoriteParams {
  final CharacterEntity character;

  ToggleFavoriteParams({required this.character});
}
