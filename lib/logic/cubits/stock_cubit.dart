import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/stock_repository.dart';
import '../states/stock_state.dart';

class StockCubit extends Cubit<StockState> {
  final StockRepository stockRepository;
  StockCubit(this.stockRepository) : super(StockInitial());

  Future<void> postData(String id, String name, String salary) async {
    emit(StockLoading());
    try {
      await stockRepository.postStockData(id, name, salary);
      emit(StockActionSuccess('Data posted successfully')); 
    } catch (e) {
      emit(StockFailure('Failed to post data'));
    }
  }
}