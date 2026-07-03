import 'package:am5_home_services_clean_arch_bloc/features/cart/domain/entities/cart_item_entity.dart';
import 'package:am5_home_services_clean_arch_bloc/features/cart/domain/usecases/cart_usecases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final GetCartItemsUseCase getCartItemsUseCase;
  final SaveCartItemsUseCase saveCartItemsUseCase;

  CartBloc({required this.getCartItemsUseCase, required this.saveCartItemsUseCase}) : super(const CartState()) {
    on<LoadCartEvent>(_onLoadCart);
    on<AddToCartEvent>(_onAddToCart);
    on<UpdateQuantityEvent>(_onUpdateQuantity);
  }

  Future<void> _onLoadCart(LoadCartEvent event, Emitter<CartState> emit) async {
    emit(state.copyWith(status: CartStatus.loading));
    try {
      final items = await getCartItemsUseCase();
      emit(state.copyWith(status: CartStatus.success, items: items));
    } catch (e) {
      emit(state.copyWith(status: CartStatus.failure, errorMessage: e.toString()));
    }
  }

  Future<void> _onAddToCart(AddToCartEvent event, Emitter<CartState> emit) async {
    final List<CartItemEntity> currentItems = List.from(state.items);
    final existingIndex = currentItems.indexWhere((i) => i.id == event.item.id);

    if (existingIndex >= 0) {
      currentItems[existingIndex] = currentItems[existingIndex].copyWith(quantity: currentItems[existingIndex].quantity + 1);
    } else {
      currentItems.add(event.item);
    }

    await saveCartItemsUseCase(currentItems);
    emit(state.copyWith(items: currentItems));
  }

  Future<void> _onUpdateQuantity(UpdateQuantityEvent event, Emitter<CartState> emit) async {
    final List<CartItemEntity> currentItems = List.from(state.items);
    final targetIndex = currentItems.indexWhere((i) => i.id == event.id);

    if (targetIndex >= 0) {
      final newQuantity = currentItems[targetIndex].quantity + event.delta;
      if (newQuantity <= 0) {
        currentItems.removeAt(targetIndex);
      } else {
        currentItems[targetIndex] = currentItems[targetIndex].copyWith(quantity: newQuantity);
      }
      await saveCartItemsUseCase(currentItems);
      emit(state.copyWith(items: currentItems));
    }
  }
}
