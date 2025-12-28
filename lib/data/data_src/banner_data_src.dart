import 'package:dio/dio.dart';
import 'package:nike_store/data/endpoints.dart';
import 'package:nike_store/data/model/banner.dart';
import 'package:nike_store/utilities/http_response_validator.dart';

abstract class IBannerDataSrc {
  Future<List<BannerSlider>> getBanner();
}

class BannerRemoteDataSrc implements IBannerDataSrc {
  final Dio httpClient;

  BannerRemoteDataSrc(this.httpClient);

  @override
  Future<List<BannerSlider>> getBanner() async {
    final List<BannerSlider> bannerList = [
      BannerSlider(
        id: 1002,
        image: "https://s3.7learn.com/7learn_PxPdLQx8/shoes2-gucyt40k.webp",
      ),
      BannerSlider(
        id: 1004,
        image:
            "https://qomnext.com/wp-content/uploads/2023/04/The-best-womens-bag-and-shoe-store-in-Qom-N3.jpg",
      ),
      BannerSlider(
        id: 1003,
        image: "https://s3.7learn.com/7learn_PxPdLQx8/shoes2-gucyt40k.webp",
      ),
    ];

    final response = await httpClient.get(EndPoints.getBannerUrl);
    HTTPResponseValidator.isValidStatusCode(response.statusCode ?? 0);
    for (var element in response.data as List) {
      bannerList.add(BannerSlider.fromJson(element));
    }

    return bannerList;
  }
}
