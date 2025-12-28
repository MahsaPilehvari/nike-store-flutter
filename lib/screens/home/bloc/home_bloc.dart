import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nike_store/data/model/banner.dart';
import 'package:nike_store/data/model/product.dart';
import 'package:nike_store/data/repository/banner_repository.dart';
import 'package:nike_store/data/repository/product_repo.dart';
import 'package:nike_store/utilities/error_handler.dart';
part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final IBannerRepository iBannerRepository;
  final IProductRepository iProductRepository;
  HomeBloc({required this.iBannerRepository, required this.iProductRepository})
    : super(HomeLoading()) {
    on<HomeEvent>((event, emit) async {
      emit(HomeLoading());
      try {
        if (event is HomeInit || event is HomeRefresh) {
          final banner = await iBannerRepository.getBanner();
          final popularProducts = await iProductRepository.getAll(
            ProductSort.popular,
          );
          final latestProducts = await iProductRepository.getAll(
            ProductSort.latest,
          );
          emit(
            HomeLoaded(
              bannerList: banner,
              latestProducts: latestProducts,
              popularProducts: popularProducts,
            ),
          );
        }
      } catch (e) {
        String errorMessage = ErrorHandler.extractMessage(e);
        emit(HomeError(message: errorMessage));
      }
    });
  }
}
