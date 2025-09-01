import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/presentation/bloc/search/search_bloc.dart';
import 'package:rick_and_morty_api/presentation/bloc/search/search_event.dart';
import 'package:rick_and_morty_api/presentation/bloc/search/search_state.dart';
import 'package:rick_and_morty_api/presentation/widgets/search_result.dart';

class CustomSearchDelegate extends SearchDelegate {
  CustomSearchDelegate() : super(searchFieldLabel: 'Search for characters...');

  final _suggestions = ['Rick', 'Morty', 'Summer', 'Beth', 'Jerry'];

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
          showSuggestions(context);
        },
        icon: Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, null),
      icon: Icon(Icons.arrow_back_outlined),
      tooltip: 'Back',
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    BlocProvider.of<CharacterSearchBloc>(
      context,
      listen: false,
    ).add(SearchCharacters(query));

    return BlocBuilder<CharacterSearchBloc, CharacterSearchState>(
      builder: (context, state) {
        if (state is CharacterSearchLoading) {
          return Center(child: CircularProgressIndicator());
        } else if (state is CharacterSearchLoaded) {
          final character = state.characters;
          if (character.isEmpty) {
            return _showErrorText('No characters with that name found');
          }

          return ListView.builder(
            itemCount: character.isNotEmpty ? character.length : 0,
            itemBuilder: (context, index) {
              CharacterEntity result = character[index];
              return SearchResult(characterResult: result);
            },
          );
        } else if (state is CharacterSearchError) {
          return _showErrorText(state.message);
        } else {
          return Center(child: Icon(Icons.now_wallpaper));
        }
      },
    );
  }

  _showErrorText(String errorMessage) {
    return Container(
      color: Colors.black,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isNotEmpty) {
      return Container();
    }

    return ListView.separated(
      padding: EdgeInsets.all(10),
      itemBuilder: (context, index) {
        return Text(
          _suggestions[index],
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
        );
      },
      separatorBuilder: (context, index) {
        return Divider();
      },
      itemCount: _suggestions.length,
    );
  }
}
