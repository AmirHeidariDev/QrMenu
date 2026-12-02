import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qrmenu/features/menu/domain/food_item_model.dart';
import 'package:qrmenu/features/menu/domain/menu_category_model.dart';
import 'package:qrmenu/features/menu/presentation/menu_providers.dart';
import 'package:qrmenu/features/menu/presentation/widgets/food_card.dart';

class MenuPage extends ConsumerWidget {
  final String? table;
  const new({super.key, this.table});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categorisProvider);
    final foodItem = ref.watch(foodItemsProvider);
    return Scaffold(
      body: SafeArea(
        child: categories.when(
          error: (error, stackTrace) => _ErrorView(
            onRetry: () {
              ref.invalidate(categorisProvider);
              ref.invalidate(foodItemsProvider);
            },
          ),
          loading: () => Center(child: CircularProgressIndicator()),
          data: (categoryList) {
            if (categoryList.isEmpty) {
              return Center(child: Text('هنوز دسته بندی ثبت نشده است'));
            }
            return foodItem.when(
              error: (error, stackTrace) => _ErrorView(
                onRetry: () {
                  ref.invalidate(foodItemsProvider);
                },
              ),
              loading: () => Center(child: CircularProgressIndicator()),
              data: (foodItemList) {
                return _MenuBody(category: categoryList, food: foodItemList);
              },
            );
          },
        ),
      ),
    );
  }
}

class _MenuBody extends StatelessWidget {
  final String? table;
  final List<MenuCategoryModel> category;
  final List<FoodItemModel> food;
  const new({super.key, required this.category, required this.food}) : table = null;

  @override
  Widget build(BuildContext context) {
    final sortedCategory = [...category]..sort((a, b) => a.order.compareTo(b.order));
    return DefaultTabController(
      length: sortedCategory.length,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 16, bottom: 8),
            child: TabBar(tabs: sortedCategory.map((category) => Tab(child: Text(category.name))).toList()),
          ),
          Expanded(
            child: TabBarView(
              children: sortedCategory.map((category) {
                final categoryFood = food.where((food) => food.categoryId == category.id).toList();
                return _CategoryList(foods: categoryFood);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryList extends StatelessWidget {
  final List<FoodItemModel> foods;
  const new({super.key, required this.foods});

  @override
  Widget build(BuildContext context) {
    if (foods.isEmpty) {
      return Text("هنوز غذایی در این دسته ثبت نشده است");
    }
    return ListView.builder(
      itemCount: foods.length,
      itemBuilder: (context, index) => FoodCart(itemModel: foods[index]),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const new({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Icon(Icons.error_outline, size: 45),
          SizedBox(height: 12),
          Text('دریافت اطلاعات منو با خطا مواجه شد'),
          SizedBox(height: 12),
          FilledButton(onPressed: onRetry, child: Text('تلاش مجدد')),
        ],
      ),
    );
  }
}
