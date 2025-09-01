import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_api/core/constants.dart';
import 'package:rick_and_morty_api/core/failure.dart';
import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/domain/usecases/get_all_characters_usecase.dart';
import 'package:rick_and_morty_api/presentation/bloc/character_list/character_list_state.dart';

class CharacterListCubit extends Cubit<CharacterListState> {
  final GetAllCharactersUseCase getAllCharacters;

  CharacterListCubit({required this.getAllCharacters})
    : super(CharacterListEmpty());

  int _currentPage = 0;
  final bool _hasReachedMax = false;

  void loadCharacter() async {
    if (state is CharacterListLoading || _hasReachedMax) return;

    final bool isFirstFetch = _currentPage == 0;

    _currentPage++;

    List<CharacterEntity> oldCharacters = [];
    if (state is CharacterListLoaded) {
      oldCharacters = (state as CharacterListLoaded).charactersList;
    }

    emit(CharacterListLoading(oldCharacters, isFirstFetch: isFirstFetch));

    try {
      final characters = await getAllCharacters(
        PageCharacterParams(page: _currentPage),
      );

      final List<CharacterEntity> updatedCharacters = oldCharacters;

      updatedCharacters.addAll(characters);

      emit(CharacterListLoaded(updatedCharacters));
    } catch (e) {
      _currentPage--;
      emit(CharacterListError(message: _mapFailureToMessage(e)));
    }
  }

  String _mapFailureToMessage(Object error) {
    switch (error) {
      case ServerFailure:
        return SERVER_FAILURE_MESSAGE;
      case CacheFailure:
        return CACHED_FAILURE_MESSAGE;
      default:
        return 'Unexpected Error CLC';
    }
  }
}
