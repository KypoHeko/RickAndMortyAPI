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

  int _currentPage = 1;

  void loadCharacter() async {
    if (state is CharacterListLoading) return;

    final currentState = state;

    var oldCharacters = <CharacterEntity>[];
    if (currentState is CharacterListLoaded) {
      oldCharacters = currentState.charactersList;
    }

    emit(CharacterListLoading(oldCharacters, isFirstFetch: _currentPage == 1));

    try {
      final characters = await getAllCharacters(
        PageCharacterParams(page: _currentPage),
      );

      print(_currentPage);
      _currentPage++;
      print(_currentPage);
      final characters2 = (state as CharacterListLoading).oldCharactersList;
      characters2.addAll(characters);
      emit(CharacterListLoaded(characters2));
    } catch (e) {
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
