import '../models/bike_model.dart';

class CartItemModel {
  final BikeModel bike;
  int quantity;

  CartItemModel({required this.bike, this.quantity = 1});

  double get totalPrice => bike.price * quantity;
}
