import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/domain/usecases/is_favorite_usecase.dart';
import 'package:rick_and_morty_api/domain/usecases/toggle_favorite_usecase.dart';
import 'package:rick_and_morty_api/presentation/bloc/favorite/favorite_cubit_simple.dart';

final sl = GetIt.instance;

class FavoriteButton extends StatelessWidget {
  final CharacterEntity character;

  const FavoriteButton({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) => FavoriteCubitSimple(
            toggleFavoriteUsecase: sl<ToggleFavoriteUseCase>(),
            isFavoriteUseCase: sl<IsFavoriteUseCase>(),
            character: character,
          ),
      child: BlocBuilder<FavoriteCubitSimple, bool>(
        builder: (context, isFavorite) {
          return IconButton(
            icon: AnimatedSwitcher(
              duration: Duration(milliseconds: 200),
              transitionBuilder: (child, animation) {
                return ScaleTransition(scale: animation, child: child);
              },
              child: Icon(
                key: ValueKey<bool>(isFavorite),
                isFavorite ? Icons.star : Icons.star_border,
                color: isFavorite ? Colors.amber : Colors.grey,
                size: 24,
              ),
            ),
            onPressed: () {
              context.read<FavoriteCubitSimple>().toggle();
            },
          );
        },
      ),
    );
  }
}
