import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/presentation/bloc/character_list/character_list_cubit.dart';
import 'package:rick_and_morty_api/presentation/bloc/character_list/character_list_state.dart';
import 'package:rick_and_morty_api/presentation/widgets/character_card.dart';

class CharactersListPage extends StatelessWidget {
  CharactersListPage({super.key});

  final scrollController = ScrollController();

  setupScrollController(BuildContext context) {
    scrollController.addListener(() {
      if (scrollController.position.atEdge) {
        if (scrollController.position.pixels != 0) {
          context.read<CharacterListCubit>().loadCharacter();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    setupScrollController(context);

    return BlocBuilder<CharacterListCubit, CharacterListState>(
      builder: (context, state) {
        List<CharacterEntity> characters = [];
        bool isLoading = false;

        if (state is CharacterListLoading && state.isFirstFetch) {
          return _loadingIndicator();
        } else if (state is CharacterListLoading) {
          characters = state.oldCharactersList;
          isLoading = true;
        } else if (state is CharacterListLoaded) {
          characters = state.charactersList;
        } else if (state is CharacterListError) {
          return Text(
            state.message,
            style: TextStyle(color: Colors.white, fontSize: 25),
          );
        }

        return ListView.separated(
          controller: scrollController,
          itemBuilder: (context, index) {
            if (index < characters.length) {
              return CharacterCard(character: characters[index]);
            } else {
              return _loadingIndicator();
            }
          },
          separatorBuilder: (context, index) {
            return Divider(color: Colors.grey[400]);
          },
          itemCount: characters.length + (isLoading ? 1 : 0),
        );
      },
    );
  }

  _loadingIndicator() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}
