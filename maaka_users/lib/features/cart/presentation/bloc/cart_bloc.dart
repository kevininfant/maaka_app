import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/cart_repository.dart';
import 'cart_event.dart';
import 'cart_state.dart';

export 'cart_event.dart';
export 'cart_state.dart';

// Bloc
class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository repository;

  CartBloc(this.repository) : super(CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<ClearCart>(_onClearCart);
    on<LoadActiveCarts>(_onLoadActiveCarts);
  }

  Future<void> _onLoadCart(LoadCart event, Emitter<CartState> emit) async {
    emit(CartLoading());
    try {
      final items = await repository.getCartItems();
      _emitLoaded(emit, items);
    } catch (e) {
      emit(const CartError("Failed to load cart"));
    }
  }

  Future<void> _onAddToCart(AddToCart event, Emitter<CartState> emit) async {
    // Optimistic or waiting? Let's wait for simplicity
    try {
      await repository.addToCart(event.item);
      add(LoadCart()); // Reload to get fresh state
    } catch (e) {
      emit(const CartError("Failed to add to cart"));
    }
  }

  Future<void> _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) async {
    try {
      await repository.removeFromCart(event.index);
      add(LoadCart());
    } catch (e) {
      emit(const CartError("Failed to remove item"));
    }
  }

  Future<void> _onClearCart(ClearCart event, Emitter<CartState> emit) async {
    try {
      await repository.clearCart();
      add(LoadCart());
    } catch (e) {
      emit(const CartError("Failed to clear cart"));
    }
  }

  void _emitLoaded(Emitter<CartState> emit, List<Map<String, dynamic>> items) {
     // Calculate total (assuming mock price is parseable or just mock total)
     // Mock calculation:
     double total = items.length * 24.00; // Mock 24 each for now or parse from item
     emit(CartLoaded(items: items, totalAmount: total));
  }

  Future<void> _onLoadActiveCarts(LoadActiveCarts event, Emitter<CartState> emit) async {
    emit(CartLoading());
    try {
      final activeCarts = await repository.getActiveCarts();
      emit(ActiveCartsLoaded(activeCarts));
    } catch (e) {
      emit(const CartError("Failed to load active carts"));
    }
  }
}
