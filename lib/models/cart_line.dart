import 'package:tesp_app/models/grocery_product.dart';

class CartLine {
  final GroceryProduct product;
  final int qty;

  CartLine({
    required this.product,
    required this.qty,
  });
}