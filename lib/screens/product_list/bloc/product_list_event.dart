part of 'product_list_bloc.dart';

sealed class ProductListEvent extends Equatable {
  const ProductListEvent();

  @override
  List<Object> get props => [];
}

class ProductListInit extends ProductListEvent {
  final int sort;
  final String searchTerm;

  const ProductListInit({required this.searchTerm, required this.sort});

  @override
  List<Object> get props => [sort, searchTerm];
}
