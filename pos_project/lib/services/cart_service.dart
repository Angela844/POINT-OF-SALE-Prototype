import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import 'package:http/http.dart' as http;

class CartService with ChangeNotifier {
  // Public fields for backward compatibility
  List<CartItem> items = [];
  List<List<CartItem>> pendingTransactions = [];

  // --------------------
  // JSON Encoding/Decoding
  // --------------------
  String encodeCartItems(List<CartItem> items) {
    return jsonEncode(items.map((item) => {
      "product_id": item.product.id,
      "name": item.product.name,
      "price": item.product.price,
      "quantity": item.quantity,
    }).toList());
  }

  List<CartItem> decodeCartItems(String jsonString) {
    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded
        .map((item) => CartItem(
      product: Product(
        id: item['product_id'],
        name: item['name'],
        price: (item['price'] as num).toDouble(),
      ),
      quantity: item['quantity'],
    ))
        .toList();
  }

  // --------------------
  // Cart Operations
  // --------------------
  void addItem(Product product, {int quantity = 1}) {
    final index = items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      items[index].quantity += quantity;
    } else {
      items.add(CartItem(product: product, quantity: quantity));
    }
    saveCart();
    notifyListeners();
  }

  void removeItem(Product product) {
    items.removeWhere((item) => item.product.id == product.id);
    saveCart();
    notifyListeners();
  }

  void clearCart() {
    items.clear();
    saveCart();
    notifyListeners();
  }

  double get totalPrice =>
      items.fold(0, (sum, item) => sum + item.product.price * item.quantity);

  // --------------------
  // Compatibility getters for old screens
  // --------------------
  double get subtotal => totalPrice;
  double get tax => subtotal * 0.16;
  double get total => subtotal + tax;

  void addProduct(Product product) => addItem(product);
  void removeProduct(Product product) => removeItem(product);

  // --------------------
  // SharedPreferences Persistence
  // --------------------
  Future<void> saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('cart', encodeCartItems(items));
  }

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('cart');
    if (data != null) {
      items = decodeCartItems(data);
    }
    notifyListeners();
  }

  Future<void> savePendingTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final encodedList = pendingTransactions.map((t) => encodeCartItems(t)).toList();
    await prefs.setStringList('pending_transactions', encodedList);
  }

  Future<void> loadPendingTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('pending_transactions');
    if (data != null) {
      pendingTransactions = data.map((e) => decodeCartItems(e)).toList();
    }
  }

  // --------------------
  // Transaction Handling
  // --------------------
  Future<bool> _sendTransaction(List<CartItem> items) async {
    try {
      final url = Uri.parse("http://172.16.94.19:8000/transactions");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "items": items.map((i) => {
            "product_id": i.product.id,
            "quantity": i.quantity,
            "price": i.product.price,
          }).toList(),
          "subtotal": subtotal,
          "tax": tax,
          "total": total,
        }),
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  Future<bool> sendTransaction(List<CartItem> items) => _sendTransaction(items);

  Future<void> checkout() async {
    final success = await _sendTransaction(items);
    if (success) {
      clearCart();
    } else {
      pendingTransactions.add(List.from(items));
      clearCart();
      await savePendingTransactions();
    }
    await saveCart();
  }

  Future<void> retryPending() async {
    final copy = List<List<CartItem>>.from(pendingTransactions);
    pendingTransactions.clear();

    for (final transaction in copy) {
      final success = await _sendTransaction(transaction);
      if (!success) {
        pendingTransactions.add(transaction);
      }
    }
    await savePendingTransactions();
  }

  // --------------------
  // Initialization
  // --------------------
  Future<void> init() async {
    await loadCart();
    await loadPendingTransactions();
  }
}
