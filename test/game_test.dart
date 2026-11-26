import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_hacivat_karagoz/oyun_hacivat_karagoz.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(hacivatKaragozConfig.title.length, 33);
    expect(hacivatKaragozConfig.tagline.length, 33);
    for (final s in hacivatKaragozConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(hacivatKaragozConfig.gameId, hacivatKaragozId);
    expect(hacivatKaragozRules.gameId, hacivatKaragozId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(hacivatKaragozRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: hacivatKaragozId, optionalMechanics: hacivatKaragozRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(hacivatKaragozRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
