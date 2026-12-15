enum GrowthStage { notSet, sprout, sapling, young, mature }

extension GrowthStageLabel on GrowthStage {
  String get label => switch (this) {
    GrowthStage.notSet => 'Stage not set',
    GrowthStage.sprout => 'Sprout',
    GrowthStage.sapling => 'Sapling',
    GrowthStage.young => 'Young',
    GrowthStage.mature => 'Mature',
  };
}

class TreeItem {
  const TreeItem({
    required this.id,
    required this.name,
    required this.species,
    required this.planted,
    required this.age,
    this.stage = GrowthStage.notSet,
    this.needsWater = false,
  });

  final int id;
  final String name;
  final String species;
  final String planted;
  final String age;
  final GrowthStage stage;
  final bool needsWater;

  TreeItem copyWith({bool? needsWater}) => TreeItem(
    id: id,
    name: name,
    species: species,
    planted: planted,
    age: age,
    stage: stage,
    needsWater: needsWater ?? this.needsWater,
  );
}
