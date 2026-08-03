import 'package:dio/dio.dart';
import 'package:my_shopping_app/data/models/stock_model.dart';

class StockRepository {
  final Dio _dio = Dio();
  final String _baseUrl = 'https://fakestoreapi.com';

  Future<List<StockModel>> fetchProducts() async {
    final response = await _dio.get('$_baseUrl/products');
    final List data = response.data;
    return data.map((json) => StockModel.fromJson(json)).toList();
  }

  Future<void> postStockData(String id, String name, String salary) async {
    // Assuming an endpoint for posting data
    await _dio.post('$_baseUrl/products', data: {
      'id': id,
      'title': name,
      'price': salary, // Using price as a proxy for salary in this fake API example
    });
  }
} 