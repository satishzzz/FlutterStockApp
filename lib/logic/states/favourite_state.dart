part of '../cubits/favourite_cubit.dart';

abstract class FavouriteState extends Equatable {
  @override
  List<Object?> get props => [];
}

class FavouriteInitial extends FavouriteState {}

class FavouriteLoading extends FavouriteState {}

class FavouriteLoaded extends FavouriteState {
  final List<Product> products;
  FavouriteLoaded(this.products);

  @override
  List<Object?> get props => [products];
}

class FavouriteError extends FavouriteState {
  final String message;
  FavouriteError(this.message);

  @override
  List<Object?> get props => [message];
} 