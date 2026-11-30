import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qrmenu/features/menu/domin/food_item_model.dart';
import 'package:qrmenu/features/menu/domin/menu_category_model.dart';
import 'package:qrmenu/features/menu/presentation/menu_providers.dart';
import 'package:qrmenu/features/menu/presentation/widgets/food_cart.dart';

class MenuPage extends ConsumerWidget {
  final String? table;
  const new({super.key, this.table});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categorisProvider);
    final foodItem = ref.watch(foodItemsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(table == null ? "منوی رستوران - میز" : "منوی رستوران $table")),
      body: categories.when(
        error: (error, stackTrace) => Center(child: Text("خطا در بارگذاری منو")),
        loading: () => Center(child: CircularProgressIndicator()),
        data: (cat) => foodItem.when(
          error: (error, stackTrace) => Center(child: Text("خطا در بارگذاری منو")),
          loading: () => Center(child: CircularProgressIndicator()),
          data: (food) => _MenuBody(catecories: cat, foodItem: food),
        ),
      ),
    );
  }
}

class _MenuBody extends StatelessWidget {
  final List<MenuCategoryModel> catecories;
  final List<FoodItemModel> foodItem;
  _MenuBody({required this.catecories, required this.foodItem});
  @override
  Widget build(BuildContext context) {
    final sorted = [...catecories]..sort((a, b) => a.order.compareTo(b.order));
    return DefaultTabController(
      length: sorted.length,
      child: Column(
        children: [
          TabBar(tabs: sorted.map((e) => Tab(text: e.name)).toList()),
          Expanded(
            child: TabBarView(
              children: sorted.map((e) {
                final list = foodItem.where((element) => element.categoryId == e.id).toList();
                print(list);
                return _CategoryList(foodItem: list);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryList extends StatelessWidget {
  final List<FoodItemModel> foodItem;
  _CategoryList({required this.foodItem});
  @override
  Widget build(BuildContext context) {
    if (foodItem.isEmpty) {
      return Center(child: Text('هنوز غذایی در این دسته نیست'));
    }
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 8),
      itemCount: foodItem.length,
      itemBuilder: (context, index) => FoodCart(itemModel: foodItem[index]),
    );
  }
}
