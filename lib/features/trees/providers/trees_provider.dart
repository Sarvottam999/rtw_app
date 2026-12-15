import 'package:flutter/foundation.dart';

import '../models/tree.dart';

enum TreeFilter { all, needsCare }

class TreesProvider extends ChangeNotifier {
  // Sample data: first three entries come from the design frames.
  List<TreeItem> _trees = const [
    TreeItem(
      id: 1,
      name: 'Ashoka',
      species: 'Ashoka',
      planted: '17 Oct 2026',
      age: '27 days old',
    ),
    TreeItem(
      id: 2,
      name: 'Anjalis Tree',
      species: 'Anjalis Tree',
      planted: '13 Oct 2026',
      age: '1 month old',
      stage: GrowthStage.sprout,
      needsWater: true,
    ),
    TreeItem(
      id: 3,
      name: 'Other Species',
      species: 'Other Species',
      planted: '13 Oct 2026',
      age: '1 month old',
    ),
    TreeItem(
      id: 4,
      name: 'Neem',
      species: 'Neem',
      planted: '10 Oct 2026',
      age: '1 month old',
    ),
    TreeItem(
      id: 5,
      name: 'Banyan',
      species: 'Banyan',
      planted: '8 Oct 2026',
      age: '1 month old',
    ),
    TreeItem(
      id: 6,
      name: 'Peepal',
      species: 'Peepal',
      planted: '5 Oct 2026',
      age: '1 month old',
    ),
    TreeItem(
      id: 7,
      name: 'Mango',
      species: 'Mango',
      planted: '2 Oct 2026',
      age: '2 months old',
    ),
    TreeItem(
      id: 8,
      name: 'Other Species',
      species: 'Other Species',
      planted: '1 Oct 2026',
      age: '2 months old',
    ),
  ];

  String _query = '';
  TreeFilter _filter = TreeFilter.all;

  TreeFilter get filter => _filter;
  int get totalCount => _trees.length;
  int get needsCareCount => _trees.where((t) => t.needsWater).length;
  int get noStageCount =>
      _trees.where((t) => t.stage == GrowthStage.notSet).length;

  int countStage(GrowthStage s) => _trees.where((t) => t.stage == s).length;

  List<TreeItem> get visible {
    final q = _query.trim().toLowerCase();
    return _trees.where((t) {
      if (_filter == TreeFilter.needsCare && !t.needsWater) return false;
      if (q.isEmpty) return true;
      return t.name.toLowerCase().contains(q) ||
          t.species.toLowerCase().contains(q);
    }).toList();
  }

  void setQuery(String v) {
    _query = v;
    notifyListeners();
  }

  void setFilter(TreeFilter f) {
    if (_filter == f) return;
    _filter = f;
    notifyListeners();
  }

  void waterTree(int id) {
    _trees = [
      for (final t in _trees) t.id == id ? t.copyWith(needsWater: false) : t,
    ];
    notifyListeners();
  }
}
