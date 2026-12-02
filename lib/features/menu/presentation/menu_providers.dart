import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qrmenu/features/menu/data/menu_repository.dart';
import 'package:qrmenu/features/menu/domain/food_item_model.dart';
import 'package:qrmenu/features/menu/domain/menu_category_model.dart';

final menuRepositoryProvider = Provider((ref) => MenuRepository());

final categorisProvider = FutureProvider<List<MenuCategoryModel>>(
  (ref) => ref.watch(menuRepositoryProvider).getCategoris(),
);

final foodItemsProvider = FutureProvider<List<FoodItemModel>>(
  (ref) => ref.watch(menuRepositoryProvider).getFoodItems(),
);
