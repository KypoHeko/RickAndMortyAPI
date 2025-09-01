import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_api/core/constants.dart';
import 'package:rick_and_morty_api/core/failure.dart';
import 'package:rick_and_morty_api/domain/usecases/search_character_usecase.dart';
import 'package:rick_and_morty_api/presentation/bloc/search/search_event.dart';
import 'package:rick_and_morty_api/presentation/bloc/search/search_state.dart';

class CharacterSearchBloc
    extends Bloc<CharacterSearchEvent, CharacterSearchState> {
  final SearchCharacterUseCase searchCharacter;

  CharacterSearchBloc({required this.searchCharacter})
    : super(CharacterEmpty()) {
    on<SearchCharacters>(_onEvent);
  }

  Future<void> _onEvent(event, emit) async {
    if (event.characterQuery.isEmpty) {
      emit(CharacterEmpty());
      return;
    }

    emit(CharacterSearchLoading());

    try {
      final characters = await searchCharacter(
        SearchCharacterParams(query: event.characterQuery),
      );

      emit(CharacterSearchLoaded(characters: characters));
    } catch (e) {
      emit(CharacterSearchError(message: _mapFailureToMessage(e)));
    }
  }

  String _mapFailureToMessage(Object error) {
    switch (error) {
      case ServerFailure:
        return SERVER_FAILURE_MESSAGE;
      case CacheFailure:
        return CACHED_FAILURE_MESSAGE;
      default:
        return 'Unexpected Error';
    }
  }
}
