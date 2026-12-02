import 'package:qrmenu/features/menu/domain/food_item_model.dart';
import 'package:qrmenu/features/menu/domain/menu_category_model.dart';

class MenuRepository {
  Future<List<MenuCategoryModel>> getCategoris() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _categoris;
  }

  Future<List<FoodItemModel>> getFoodItems() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return _foodItems;
  }

  static const _categoris = <MenuCategoryModel>[
    MenuCategoryModel(id: 'c1', name: 'غذای اصلی', order: 1),
    MenuCategoryModel(id: 'c2', name: 'پیتزا', order: 2),
    MenuCategoryModel(id: 'c3', name: 'نوشیدنی گرم', order: 3),
    MenuCategoryModel(id: 'c4', name: 'نوشیدنی سرد', order: 4),
    MenuCategoryModel(id: 'c5', name: 'دسر', order: 5),
  ];

  static const _foodItems = <FoodItemModel>[
    FoodItemModel(
      id: 'i1',
      name: 'چلوکباب کوبیده',
      description: 'دو سیخ کوبیده با برنج ایرانی و گوجه',
      price: 520000,
      categoryId: 'c1',
      tages: ["پرفروش"],
    ),
    FoodItemModel(
      id: 'i2',
      name: 'پیتزا پپرونی',
      description: 'پنیر  موزارلا پپرونی و سس ',
      price: 740000,
      categoryId: 'c2',
      tages: ["تند"],
    ),
    FoodItemModel(
      id: 'i3',
      name: 'لاته',
      description: 'اسپرسو با شیر بخارداده',
      price: 150000,
      categoryId: 'c3',
      tages: [],
    ),
    FoodItemModel(
      id: 'i4',
      name: 'لیموناد نعناع',
      description: 'لیموناد تازه با  نعناع و یخ',
      price: 98000,
      categoryId: 'c4',
      tages: ['تازه'],
    ),
    FoodItemModel(
      id: 'i5',
      name: 'تیرامیسو',
      description: 'دسر ایتالیایی با قهوه و کاکائو',
      price: 190000,
      categoryId: 'c5',
      isAvailable: false,
    ),
  ];
}
