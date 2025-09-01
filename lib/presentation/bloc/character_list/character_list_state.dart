import 'package:rick_and_morty_api/domain/entites/character_entity.dart';

abstract class CharacterListState {
  const CharacterListState();
}

class CharacterListEmpty extends CharacterListState {}

class CharacterListLoading extends CharacterListState {
  final List<CharacterEntity> oldCharactersList;
  final bool isFirstFetch;

  CharacterListLoading(this.oldCharactersList, {this.isFirstFetch = false});
}

class CharacterListLoaded extends CharacterListState {
  final List<CharacterEntity> charactersList;

  CharacterListLoaded(this.charactersList);
}

class CharacterListError extends CharacterListState {
  final String message;

  CharacterListError({required this.message});
}
