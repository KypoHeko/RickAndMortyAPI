import 'package:rick_and_morty_api/domain/repository/favorite_repository.dart';

class IsFavoriteUseCase {
  final FavoriteRepository favoriteRepository;

  IsFavoriteUseCase(this.favoriteRepository);

  Future<bool> call(int characterId) async {
    return await favoriteRepository.isFavorite(characterId);
  }
}
