import 'package:flutter/foundation.dart';
import '../models/item_model.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<int> _favoriteIds = [];
  final List<ItemModel> _allItems = List.generate(
    10,
    (index) => ItemModel(
      id: index,
      title: 'Elemento $index',
      imageUrl: 'assets/images/imagen.jpg',
    ),
  );

  List<ItemModel> get allItems => _allItems;

  List<ItemModel> get favoriteItems {
    return _allItems.where((item) => _favoriteIds.contains(item.id)).toList();
  }

  bool isFavorite(int id) {
    return _favoriteIds.contains(id);
  }

  void toggleFavorite(int id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }
}
