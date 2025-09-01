import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/domain/repository/favorite_repository.dart';

class GetFavoritesUseCase {
  final FavoriteRepository favoriteRepository;

  GetFavoritesUseCase(this.favoriteRepository);
  
  Future<List<CharacterEntity>> call(PageFavoriteParams params) async {
    return await favoriteRepository.getFavorites(params.page);
  }
}

class PageFavoriteParams {
  final int page;

  PageFavoriteParams({required this.page});
}
