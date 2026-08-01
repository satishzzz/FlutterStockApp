import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/product.dart';

part '../states/cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final List<_CartItem> _items = [];

  void addToCart(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      _items[index] = _items[index].copyWith(quantity: _items[index].quantity + 1);
    } else {
      _items.add(_CartItem(product: product, quantity: 1));
    }
    emit(CartUpdated(List<_CartItem>.from(_items)));
  }

  void removeFromCart(Product product) {
    _items.removeWhere((item) => item.product.id == product.id);
    emit(CartUpdated(List<_CartItem>.from(_items)));
  }

  void updateQuantity(Product product, int quantity) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index != -1 && quantity > 0) {
      _items[index] = _items[index].copyWith(quantity: quantity);
      emit(CartUpdated(List<_CartItem>.from(_items)));
    } else if (index != -1 && quantity == 0) {
      removeFromCart(product);
    }
  }

  void clearCart() {
    _items.clear();
    emit(CartUpdated(List<_CartItem>.from(_items)));
  }
}

class _CartItem extends Equatable {
  final Product product;
  final int quantity;
  const _CartItem({required this.product, required this.quantity});

  _CartItem copyWith({Product? product, int? quantity}) {
    return _CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [product, quantity];
} 