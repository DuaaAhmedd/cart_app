import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/product_model.dart';
import '../../data/product_order_model.dart';
import '../../data/repositories/cart_repository.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository _cartRepository;

  CartCubit(this._cartRepository) : super(CartLoading()) {
    _loadInitialData();
  }

  void _loadInitialData() {
    try {
      final products = _cartRepository.getProducts();
      emit(CartLoaded(products: products, cartItems: []));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  void addToCart(ProductModel product) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      final existingItemIndex = currentState.cartItems.indexWhere(
        (item) => item.productModel.name == product.name,
      );

      List<ProductOrderModel> updatedCartItems;

      if (existingItemIndex != -1) {
        updatedCartItems = List<ProductOrderModel>.from(currentState.cartItems);
        updatedCartItems[existingItemIndex] =
            updatedCartItems[existingItemIndex].copyWith(
              quantity: updatedCartItems[existingItemIndex].quantity + 1,
            );
      } else {
        updatedCartItems = [
          ...currentState.cartItems,
          ProductOrderModel(productModel: product),
        ];
      }

      emit(currentState.copyWith(cartItems: updatedCartItems));
    }
  }

  void increaseQuantity(int index) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      if (index >= 0 && index < currentState.cartItems.length) {
        final updatedCartItems = List<ProductOrderModel>.from(
          currentState.cartItems,
        );
        updatedCartItems[index] = updatedCartItems[index].copyWith(
          quantity: updatedCartItems[index].quantity + 1,
        );
        emit(currentState.copyWith(cartItems: updatedCartItems));
      }
    }
  }

  void decreaseQuantity(int index) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      if (index >= 0 && index < currentState.cartItems.length) {
        final updatedCartItems = List<ProductOrderModel>.from(
          currentState.cartItems,
        );
        if (updatedCartItems[index].quantity > 1) {
          updatedCartItems[index] = updatedCartItems[index].copyWith(
            quantity: updatedCartItems[index].quantity - 1,
          );
          emit(currentState.copyWith(cartItems: updatedCartItems));
        } else {
          removeFromCart(index);
        }
      }
    }
  }

  void removeFromCart(int index) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      if (index >= 0 && index < currentState.cartItems.length) {
        final updatedCartItems = List<ProductOrderModel>.from(
          currentState.cartItems,
        );
        updatedCartItems.removeAt(index);
        emit(currentState.copyWith(cartItems: updatedCartItems));
      }
    }
  }

  double getTotalPrice() {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      return currentState.cartItems.fold(
        0.0,
        (sum, item) => sum + (item.productModel.price * item.quantity),
      );
    }
    return 0.0;
  }

  int getTotalItems() {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      return currentState.cartItems.fold(0, (sum, item) => sum + item.quantity);
    }
    return 0;
  }
}
