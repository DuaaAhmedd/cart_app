import 'package:equatable/equatable.dart';
import '../../data/product_model.dart';
import '../../data/product_order_model.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<ProductModel> products;
  final List<ProductOrderModel> cartItems;

  const CartLoaded({required this.products, required this.cartItems});

  @override
  List<Object?> get props => [products, cartItems];

  CartLoaded copyWith({
    List<ProductModel>? products,
    List<ProductOrderModel>? cartItems,
  }) {
    return CartLoaded(
      products: products ?? this.products,
      cartItems: cartItems ?? this.cartItems,
    );
  }
}

class CartError extends CartState {
  final String message;

  const CartError(this.message);

  @override
  List<Object?> get props => [message];
}
