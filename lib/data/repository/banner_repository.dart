import 'package:dio/dio.dart';
import 'package:nike_store/data/data_src/banner_data_src.dart';
import 'package:nike_store/data/model/banner.dart';

abstract class IBannerRepository {
  Future<List<BannerSlider>> getBanner();
}

class BannerRepository implements IBannerRepository {
  final IBannerDataSrc _iBannerDataSrc;

  BannerRepository(this._iBannerDataSrc);
  @override
  Future<List<BannerSlider>> getBanner() => _iBannerDataSrc.getBanner();
}

final bannerRepository = BannerRepository(BannerRemoteDataSrc(Dio()));
