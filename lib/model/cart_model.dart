import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  final List _shopitems = [
    ["Avocado", "4.00", "assets/images/avocado.png", Colors.green],
    ["carrot", "2.00", "assets/images/Carrot.png", Colors.orange],
  ];

  List _cartItems = [];

  get shopitems => _shopitems;

  get cartItems => _cartItems;

  void addItemToCart(int index) {
    _cartItems.add(_shopitems[index]);
    notifyListeners();
  }

  void removeItemFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  String calculateTotal() {
    double total = 0.0;
    for (var item in _cartItems) {
      total += double.parse(item[1]);
    }
    return total.toStringAsFixed(2);
  }
}
