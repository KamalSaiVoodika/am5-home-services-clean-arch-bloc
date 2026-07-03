import '../../domain/entities/cart_item_entity.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_local_data_source.dart';
import '../models/cart_item_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;
  CartRepositoryImpl(this.localDataSource);

  @override
  Future<List<CartItemEntity>> getCartItems() async {
    return await localDataSource.getCachedCart();
  }

  @override
  Future<void> saveCartItems(List<CartItemEntity> items) async {
    final models = items.map((e) => CartItemModel(
      id: e.id, 
      name: e.name, 
      price: e.price, 
      quantity: e.quantity,
    )).toList();
    await localDataSource.cacheCart(models);
  }
}