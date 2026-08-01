import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/repositories/product_repository.dart';
import '../../data/models/product.dart';

part '../states/product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepository productRepository;
  ProductCubit(this.productRepository) : super(ProductInitial());

  List<Product> _allProducts = [];
  List<String> _categories = [];

  Future<void> fetchProducts() async {
    emit(ProductLoading());
    try {
      _allProducts = await productRepository.fetchProducts();
      _categories = await productRepository.fetchCategories();
      emit(ProductLoaded(_allProducts, _categories));

      print("PRODUCT DATA: ${_allProducts.length}");
    } catch (e) {
      emit(ProductError('Failed to load products-> $e'));
    }
  }

  void search(String query) {
    final filtered = _allProducts.where((p) => p.title.toLowerCase().contains(query.toLowerCase())).toList();
    emit(ProductLoaded(filtered, _categories));
  }

  void filterByCategory(String category) {
    final filtered = _allProducts.where((p) => p.category == category).toList(); // where is similar to kotlin filter
    emit(ProductLoaded(filtered, _categories));
  }
} 