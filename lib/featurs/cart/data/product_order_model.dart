import 'product_model.dart';

class ProductOrderModel {
  final int quantity;
  final ProductModel productModel;

  ProductOrderModel({this.quantity = 1, required this.productModel});

  ProductOrderModel copyWith({int? quantity, ProductModel? productModel}) {
    return ProductOrderModel(
      quantity: quantity ?? this.quantity,
      productModel: productModel ?? this.productModel,
    );
  }
}
