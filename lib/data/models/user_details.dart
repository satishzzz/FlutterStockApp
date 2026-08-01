import 'package:equatable/equatable.dart';

class UserDetails extends Equatable {
  final int id;
  final String username;
  final String email;
  final String? password;

  const UserDetails({required this.id, required this.username, required this.email, this.password});

  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(id: json['id'], username: json['username'], email: json['email'], password: json['password']);
  }

  @override
  List<Object?> get props => [id, username, email, password];
}
