import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/domain/usecases/is_favorite_usecase.dart';
import 'package:rick_and_morty_api/domain/usecases/toggle_favorite_usecase.dart';

class FavoriteCubitSimple extends Cubit<bool> {
  final ToggleFavoriteUseCase _toggleFavoriteUsecase;
  final IsFavoriteUseCase _isFavoriteUseCase;
  final CharacterEntity _character;

  bool _hasLoadedInitialStatus = false;

  FavoriteCubitSimple({
    required ToggleFavoriteUseCase toggleFavoriteUsecase,
    required IsFavoriteUseCase isFavoriteUseCase,
    required CharacterEntity character,
  }) : _toggleFavoriteUsecase = toggleFavoriteUsecase,
       _isFavoriteUseCase = isFavoriteUseCase,
       _character = character,
       super(false) {
    _loadInitialStatus();
  }

  Future<void> _loadInitialStatus() async {
    try {
      final bool status = await _isFavoriteUseCase(_character.id);
      _hasLoadedInitialStatus = true;
      emit(status);
    } catch (e) {
      _hasLoadedInitialStatus = false;
    }
  }

  Future<void> toggle() async {
    if (!_hasLoadedInitialStatus) return;

    final bool currentStatus = state;
    try {
      await _toggleFavoriteUsecase(ToggleFavoriteParams(character: _character));
      emit(!currentStatus);
    } catch (e) {}
  }
}
