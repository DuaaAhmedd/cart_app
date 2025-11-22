import 'package:flutter/material.dart';
import '../../data/product_model.dart';

class ProductItemBuilder extends StatelessWidget {
  const ProductItemBuilder({super.key, required this.productModel});
  final ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            offset: Offset.zero,
            color: Colors.grey.shade300,
            blurRadius: 8,
            spreadRadius: 6,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 100,
            width: 100,
            child: Image.network(productModel.imagePath, fit: BoxFit.cover),
          ),
          SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              children: [
                Text(productModel.name),
                Text(productModel.price.toString()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
