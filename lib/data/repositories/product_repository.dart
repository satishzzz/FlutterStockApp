import 'package:dio/dio.dart';
import 'package:my_shopping_app/data/models/user_details.dart';
import '../models/product.dart';

class ProductRepository {
  final Dio _dio = Dio();
  final String _baseUrl = 'https://fakestoreapi.com';

  Future<List<Product>> fetchProducts() async {
    final response = await _dio.get('$_baseUrl/products');
    final List data = response.data;
    return data.map((json) => Product.fromJson(json)).toList();
  }

  Future<List<String>> fetchCategories() async {
    final response = await _dio.get('$_baseUrl/products/categories');
    final List data = response.data;
    return data.cast<String>();
  }

  Future<Product> fetchProductById(int id) async {
    final response = await _dio.get('$_baseUrl/products/$id');
    return Product.fromJson(response.data);
  }
  
  Future<UserDetails> getUserData(int userId) async{
    final response = await _dio.get('$_baseUrl/users/$userId');
    return UserDetails.fromJson(response.data);
    
  }

  Future<List<Product>> getFavourites() async {
    final response = await _dio.get('$_baseUrl/products');
    final List data = response.data;
    return data.map((json) => Product.fromJson(json)).toList();
  }
} 