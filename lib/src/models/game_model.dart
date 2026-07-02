import 'package:hive/hive.dart';

part 'game_model.g.dart';

@HiveType(typeId: 0)
class GameModel extends HiveObject {
  @HiveField(0)
  String date;

  @HiveField(1)
  String gameType;

  @HiveField(2)
  Map<String, List<int>> gameState;

  GameModel(this.date, this.gameType, this.gameState);
}
