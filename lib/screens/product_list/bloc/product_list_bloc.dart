import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:nike_store/data/model/product.dart';
import 'package:nike_store/data/repository/product_repo.dart';
import 'package:nike_store/utilities/error_handler.dart';

part 'product_list_event.dart';
part 'product_list_state.dart';

class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  final IProductRepository _iProductRepository;
  ProductListBloc(this._iProductRepository) : super(ProductListLoading()) {
    on<ProductListInit>((event, emit) async {
      emit(ProductListLoading());

      try {
        final productList = event.searchTerm.isEmpty
            ? await _iProductRepository.getAll(event.sort)
            : await _iProductRepository.getBySearch(event.searchTerm);

        emit(
          ProductListLoaded(
            event.sort,
            ProductSort.sortNames,
            productList: productList,
          ),
        );
      } catch (e) {
        String errorMessage = ErrorHandler.extractMessage(e);
        emit(ProductListError(message: errorMessage));
      }
    });
  }
}
