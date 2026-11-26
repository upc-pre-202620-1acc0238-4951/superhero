import 'package:flutter/material.dart';
import 'package:superhero/features/home/application/get_heroes_use_case.dart';
import 'package:superhero/features/home/domain/hero.dart' as hero;

class HomeViewModel extends ChangeNotifier {
  final GetHeroesUseCase _getHeroes;

  List<hero.Hero> heroes = [];
  bool isLoading = false;
  String? errorMessage;

  new({required this._getHeroes});

  Future<void> searchHeroes(String query) async {

    isLoading = true;
    notifyListeners();

    try {
      heroes = await _getHeroes.execute(query);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }

    
  }


}