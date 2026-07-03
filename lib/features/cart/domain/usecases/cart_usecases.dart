import '../entities/cart_item_entity.dart';
import '../repositories/cart_repository.dart';

class GetCartItemsUseCase {
  final CartRepository repository;
  GetCartItemsUseCase(this.repository);

  Future<List<CartItemEntity>> call() => repository.getCartItems();
}

class SaveCartItemsUseCase {
  final CartRepository repository;
  SaveCartItemsUseCase(this.repository);

  Future<void> call(List<CartItemEntity> items) => repository.saveCartItems(items);
}