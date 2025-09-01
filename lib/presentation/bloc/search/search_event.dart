abstract class CharacterSearchEvent {
  const CharacterSearchEvent();
}

class SearchCharacters extends CharacterSearchEvent {
  final String characterQuery;

  SearchCharacters(this.characterQuery);
}
