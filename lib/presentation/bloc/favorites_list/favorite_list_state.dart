import 'package:rick_and_morty_api/domain/entites/character_entity.dart';

abstract class FavoriteListState {
  const FavoriteListState();
}

class FavoriteListEmpty extends FavoriteListState {}

class FavoriteListLoading extends FavoriteListState {
  final List<CharacterEntity> oldFavoritesList;
  final bool isFirstFetch;

  FavoriteListLoading(this.oldFavoritesList, {this.isFirstFetch = false});
}

class FavoriteListLoaded extends FavoriteListState {
  final List<CharacterEntity> favoritesList;

  FavoriteListLoaded(this.favoritesList);
}

class FavoriteListError extends FavoriteListState {
  final String message;

  FavoriteListError({required this.message});
}
