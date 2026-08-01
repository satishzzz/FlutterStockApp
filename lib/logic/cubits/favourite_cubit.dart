import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/repositories/product_repository.dart';
import '../../data/models/product.dart';

part '../states/favourite_state.dart';

class FavouriteCubit extends Cubit<FavouriteState> {
  final ProductRepository productRepository;
  FavouriteCubit(this.productRepository) : super(FavouriteInitial());

  Future<void> fetchFavourites() async {
    emit(FavouriteLoading());
    try {
      final allProducts = await productRepository.getFavourites();
      final favourites = allProducts.where((p) => p.rating.rate >= 4).toList();
      emit(FavouriteLoaded(favourites));
    } catch (e) {
      emit(FavouriteError('Failed to load favourites -> $e'));
    }
  }
} 