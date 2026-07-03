import 'package:hive/hive.dart';
import '../models/cart_item_model.dart';

abstract class CartLocalDataSource {
  Future<List<CartItemModel>> getCachedCart();
  Future<void> cacheCart(List<CartItemModel> items);
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final Box cartBox = Hive.box('cart_box');

  @override
  Future<List<CartItemModel>> getCachedCart() async {
    final List<dynamic> rawData = cartBox.get('items', defaultValue: []);
    return rawData.map((e) => CartItemModel.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  @override
  Future<void> cacheCart(List<CartItemModel> items) async {
    final data = items.map((e) => e.toJson()).toList();
    await cartBox.put('items', data);
  }
}