import 'package:superhero/features/home/domain/hero.dart';
import 'package:superhero/features/home/domain/hero_repository.dart';

class GetHeroesUseCase {
  final HeroRepository _heroRepository;

  const new(this._heroRepository);

  Future<List<Hero>> execute(String query) async {
    return await _heroRepository.getHeroes(query);
  }
}
