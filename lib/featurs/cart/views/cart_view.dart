import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/appColors.dart';
import '../../../core/wedgets/defult_btn.dart';
import '../cubit/cart_cubit/cart_cubit.dart';
import '../cubit/cart_cubit/cart_state.dart';
import '../data/repositories/cart_repository.dart';
import 'widgets/product_item_builder.dart';
import 'widgets/product_order_item.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CartCubit(CartRepository()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Cart'),
          backgroundColor: AppColors.backgroundColor,
        ),
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is CartLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is CartError) {
              return Center(child: Text('Error: ${state.message}'));
            }

            if (state is CartLoaded) {
              final cubit = BlocProvider.of<CartCubit>(context);
              final totalPrice = state.cartItems.fold(
                0.0,
                (sum, item) => sum + (item.productModel.price * item.quantity),
              );
              final totalItems = state.cartItems.fold(
                0,
                (sum, item) => sum + item.quantity,
              );

              return Column(
                children: [
                  SizedBox(
                    height: 150,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) => InkWell(
                        onTap: () {
                          cubit.addToCart(state.products[index]);
                        },
                        child: ProductItemBuilder(
                          productModel: state.products[index],
                        ),
                      ),
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 10),
                      itemCount: state.products.length,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: state.cartItems.isEmpty
                        ? const Center(child: Text('Your cart is empty'))
                        : ListView.separated(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            itemBuilder: (context, index) => ProductOrderItem(
                              productOrderModel: state.cartItems[index],
                              onAdd: () {
                                cubit.increaseQuantity(index);
                              },
                              onRemove: () {
                                cubit.decreaseQuantity(index);
                              },
                            ),
                            separatorBuilder: (context, index) =>
                                const SizedBox(height: 20),
                            itemCount: state.cartItems.length,
                          ),
                  ),
                  if (state.cartItems.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Total Items: $totalItems',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Total Price: \$${totalPrice.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          DefaultBtn(
                            text: 'Order Now',
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Order placed successfully!'),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
