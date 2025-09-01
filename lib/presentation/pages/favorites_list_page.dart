import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/presentation/bloc/favorites_list/favorite_list_cubit.dart';
import 'package:rick_and_morty_api/presentation/bloc/favorites_list/favorite_list_state.dart';
import 'package:rick_and_morty_api/presentation/widgets/character_card.dart';

class FavoritesListPage extends StatelessWidget {
  FavoritesListPage({super.key});

  final scrollController = ScrollController();

  setupScrollController(BuildContext context) {
    scrollController.addListener(() {
      if (scrollController.position.atEdge) {
        if (scrollController.position.pixels != 0) {
          context.read<FavoriteListCubit>().loadFavorite();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    setupScrollController(context);

    return BlocBuilder<FavoriteListCubit, FavoriteListState>(
      builder: (context, state) {
        List<CharacterEntity> favorites = [];
        bool isLoading = false;

        if (state is FavoriteListLoading && state.isFirstFetch) {
          return _loadingIndicator();
        } else if (state is FavoriteListLoading) {
          favorites = state.oldFavoritesList;
          isLoading = true;
        } else if (state is FavoriteListLoaded) {
          favorites = state.favoritesList;
        } else if (state is FavoriteListError) {
          return Text(
            state.message,
            style: TextStyle(color: Colors.white, fontSize: 25),
          );
        }

        return ListView.separated(
          controller: scrollController,
          itemBuilder: (context, index) {
            if (index < favorites.length) {
              return CharacterCard(character: favorites[index]);
            } else {
              return _loadingIndicator();
            }
          },
          separatorBuilder: (context, index) {
            return Divider(color: Colors.grey[400]);
          },
          itemCount: favorites.length + (isLoading ? 1 : 0),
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
