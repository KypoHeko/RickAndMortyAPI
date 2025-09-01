import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_api/core/constants.dart';
import 'package:rick_and_morty_api/core/failure.dart';
import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/domain/usecases/get_favorites_usecase.dart';
import 'package:rick_and_morty_api/presentation/bloc/favorites_list/favorite_list_state.dart';

class FavoriteListCubit extends Cubit<FavoriteListState> {
  final GetFavoritesUseCase getAllFavorites;

  FavoriteListCubit({required this.getAllFavorites})
    : super(FavoriteListEmpty());

  int page = 1;

  void loadFavorite() async {
    if (state is FavoriteListLoading) return;

    final currentState = state;

    var oldFavorite = <CharacterEntity>[];
    if (currentState is FavoriteListLoaded) {
      oldFavorite = currentState.favoritesList;
    }

    emit(FavoriteListLoading(oldFavorite, isFirstFetch: page == 1));

    try {
      final favorites = await getAllFavorites(PageFavoriteParams(page: page));

      page++;
      final favorites2 = (state as FavoriteListLoading).oldFavoritesList;
      favorites2.addAll(favorites);
      emit(FavoriteListLoaded(favorites2));
    } catch (e) {
      emit(FavoriteListError(message: _mapFailureToMessage(e)));
    }
  }

  String _mapFailureToMessage(Object error) {
    switch (error) {
      case CacheFailure:
        return CACHED_FAILURE_MESSAGE;
      default:
        return 'Unexpected Error FC';
    }
  }
}
