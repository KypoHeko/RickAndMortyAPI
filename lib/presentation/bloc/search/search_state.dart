import 'package:rick_and_morty_api/domain/entites/character_entity.dart';

abstract class CharacterSearchState {
  const CharacterSearchState();
}

class CharacterEmpty extends CharacterSearchState {}

class CharacterSearchLoading extends CharacterSearchState {}

class CharacterSearchLoaded extends CharacterSearchState {
  final List<CharacterEntity> characters;

  CharacterSearchLoaded({required this.characters});
}

class CharacterSearchError extends CharacterSearchState {
  final String message;

  CharacterSearchError({required this.message});
}
