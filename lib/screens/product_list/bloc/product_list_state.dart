part of 'product_list_bloc.dart';

sealed class ProductListState extends Equatable {
  const ProductListState();

  @override
  List<Object> get props => [];
}

final class ProductListLoading extends ProductListState {}

final class ProductListLoaded extends ProductListState {
  final List productList;
  final int sort;
  final List<String> sortNames;

  const ProductListLoaded(
    this.sort,
    this.sortNames, {
    required this.productList,
  });
  @override
  List<Object> get props => [productList, sort, sortNames];
}

final class ProductListError extends ProductListState {
  final String message;

  const ProductListError({required this.message});

  @override
  List<Object> get props => [message];
}
