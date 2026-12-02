import 'package:material_ui/material_ui.dart';
import 'package:qrmenu/core/constants/format.dart';
import 'package:qrmenu/features/menu/domain/food_item_model.dart';

class FoodCart extends StatelessWidget {
  final FoodItemModel itemModel;
  const new({super.key, required this.itemModel});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Opacity(
        opacity: itemModel.isAvailable ? 1 : 0.5,
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.restaurant, size: 32),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      itemModel.name,
                      style: theme.textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text(
                      itemModel.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall,
                    ),
                    SizedBox(height: 4),
                    Text(
                      itemModel.isAvailable ? formatPrice(itemModel.price) : 'ناموجود',
                      style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
