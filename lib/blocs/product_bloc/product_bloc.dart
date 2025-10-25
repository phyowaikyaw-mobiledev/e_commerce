import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc() : super(ProductInit()) {
    on<GetProductEvent>((event, emit) async {
      try {
        emit(ProductLoading());
        await Future.delayed(const Duration(seconds: 7));
        emit(ProductLoaded());
      } catch (e) {
        emit(ProductLoadError());
      }
    });
  }
}
