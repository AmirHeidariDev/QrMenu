import 'package:intl/intl.dart';

String formatPrice(int price) {
  final text = NumberFormat("#,###").format(price);
  return text;
}
