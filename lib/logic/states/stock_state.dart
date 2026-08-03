
import 'package:equatable/equatable.dart';
import '../../data/models/stock_model.dart';

abstract class StockState extends Equatable {
  @override
  List<Object?> get props => [];
}

class StockInitial extends StockState {}

class StockLoading extends StockState {}

class StockActionSuccess extends StockState {
  final String message;

  StockActionSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class StockSuccess extends StockState {
  final StockModel stockModel;

  StockSuccess(this.stockModel);

  @override
  List<Object?> get props => [stockModel];
}

class StockFailure extends StockState {
  final String message;

  StockFailure(this.message);

  @override
  List<Object?> get props => [message];
}
