part of 'home_bloc.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

final class HomeLoading extends HomeState {}

final class HomeError extends HomeState {
  final String message;
  const HomeError({required this.message});

  @override
  List<Object> get props => [message];
}

final class HomeLoaded extends HomeState {
  final List<BannerSlider> bannerList;
  final List<Product> latestProducts;
  final List<Product> popularProducts;

  const HomeLoaded({
    required this.bannerList,
    required this.latestProducts,
    required this.popularProducts,
  });

  @override
  List<Object> get props => [bannerList, latestProducts, popularProducts];
}
