import 'package:equatable/equatable.dart';

class StockModel extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? token;

  const StockModel({
    required this.id,
    required this.name,
    required this.email,
    this.token,
  });
  factory StockModel.fromJson(Map<String, dynamic> json) {
    return StockModel(
      id: json['id'],
      name: json['title'],
      email: json['description'],
      token: json['category'],
    );
  }

  @override
  List<Object?> get props => [id, name, email, token];
} 