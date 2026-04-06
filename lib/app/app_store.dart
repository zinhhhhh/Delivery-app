import 'package:flutter/material.dart';
import 'package:tesp_app/data/mock_data.dart';
import 'package:tesp_app/models/cart_line.dart';
import 'package:tesp_app/models/grocery_product.dart';

final appStore = AppStore();

class AppStore extends ChangeNotifier {
  final Set<String> _favorites = <String>{};
  final Map<String, int> _cart = <String, int>{};

  String cardHolder = 'Alexandra Smith';
  String cardNumber = '4747 4747 4747 4747';
  String expiryDate = '07/21';
  String cvc = '474';

  String addressName = 'Alexandra Smith';
  String addressLine1 = 'Cesu 31 k-2 5th, SIA Chili';
  String addressLine2 = 'Riga';
  String addressLine3 = 'LV-1012';
  String addressLine4 = 'Latvia';

  String deliveryMethod = 'By Drone';
  bool contactless = true;

  int get favoriteCount => _favorites.length;

  bool isFavorite(String id) => _favorites.contains(id);

  void toggleFavorite(String id) {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }
    notifyListeners();
  }

  int quantityOf(String id) => _cart[id] ?? 0;

  int get cartCount => _cart.values.fold(0, (sum, item) => sum + item);

  void addToCart(String id) {
    _cart[id] = (_cart[id] ?? 0) + 1;
    notifyListeners();
  }

  void decreaseFromCart(String id) {
    final current = _cart[id] ?? 0;
    if (current <= 1) {
      _cart.remove(id);
    } else {
      _cart[id] = current - 1;
    }
    notifyListeners();
  }

  void removeFromCart(String id) {
    if (_cart.containsKey(id)) {
      _cart.remove(id);
      notifyListeners();
    }
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  GroceryProduct _findProductById(String id) {
    return allProducts.firstWhere(
          (item) => item.id == id,
      orElse: () => allProducts.first,
    );
  }

  List<CartLine> get cartItems {
    return _cart.entries.map((entry) {
      final product = _findProductById(entry.key);
      return CartLine(product: product, qty: entry.value);
    }).toList();
  }

  double get totalPrice {
    double total = 0;
    for (final line in cartItems) {
      total += line.product.price * line.qty;
    }
    return total;
  }

  String get maskedCard {
    final clean = cardNumber.replaceAll(' ', '');
    if (clean.length < 4) return cardNumber;
    return '**** **** **** ${clean.substring(clean.length - 4)}';
  }

  String get fullAddress =>
      '$addressName\n$addressLine1\n$addressLine2\n$addressLine3\n$addressLine4';

  bool get hasAddress {
    return addressName.trim().isNotEmpty &&
        addressLine1.trim().isNotEmpty &&
        addressLine2.trim().isNotEmpty &&
        addressLine3.trim().isNotEmpty &&
        addressLine4.trim().isNotEmpty;
  }

  bool get hasValidCard {
    final cleanNumber = cardNumber.replaceAll(RegExp(r'\s+'), '');
    final expiryValid = RegExp(r'^(0[1-9]|1[0-2])\/\d{2}$')
        .hasMatch(expiryDate.trim());
    final cvcValid = RegExp(r'^\d{3,4}$').hasMatch(cvc.trim());

    return cardHolder.trim().isNotEmpty &&
        RegExp(r'^\d{12,19}$').hasMatch(cleanNumber) &&
        expiryValid &&
        cvcValid;
  }

  String? checkoutErrorMessage() {
    if (cartCount == 0) {
      return 'Cart is empty.';
    }
    if (!hasAddress) {
      return 'Delivery address is missing.';
    }
    if (!hasValidCard) {
      return 'Card information is invalid.';
    }
    return null;
  }

  void updateCard({
    required String holder,
    required String number,
    required String expiry,
    required String newCvc,
  }) {
    cardHolder = holder;
    cardNumber = number;
    expiryDate = expiry;
    cvc = newCvc;
    notifyListeners();
  }

  void updateAddress({
    required String name,
    required String line1,
    required String line2,
    required String line3,
    required String line4,
  }) {
    addressName = name;
    addressLine1 = line1;
    addressLine2 = line2;
    addressLine3 = line3;
    addressLine4 = line4;
    notifyListeners();
  }

  void updateDelivery(String value) {
    deliveryMethod = value;
    notifyListeners();
  }

  void updateContactless(bool value) {
    contactless = value;
    notifyListeners();
  }

  void completeOrder() {
    clearCart();
  }
}