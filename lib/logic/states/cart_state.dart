part of '../cubits/cart_cubit.dart';

abstract class CartState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartUpdated extends CartState {
  final List<_CartItem> items;

  CartUpdated(this.items);

  @override
  List<Object?> get props => [items];
}
