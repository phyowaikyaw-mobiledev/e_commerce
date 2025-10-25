part of 'product_bloc.dart';

abstract class ProductState extends Equatable {
  @override
  List<Object> get props => [];
}

class ProductInit extends ProductState {
  //
}

class ProductLoading extends ProductState {
  //
}

class ProductLoaded extends ProductState {
  //
}

class ProductEmpty extends ProductState {
  //
}

class ProductLoadError extends ProductState {
  //
}
