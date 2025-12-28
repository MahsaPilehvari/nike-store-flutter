class EndPoints {
  static const String baseURL = "http://fapi.7learn.com/api/v1";
  static const String getBySortUrl =
      "http://fapi.7learn.com/api/v1/product/list?sort=";
  static const String getBySearchUrl =
      "https://fapi.7learn.com/api/v1/product/search?q=";
  static const String getBannerUrl = "$baseURL/banner/slider";
  static const String getCommentsUrl = "$baseURL/comment/list?product_id=";
  static const String addToCartUrl = "https://fapi.7learn.com/api/v1/cart/add";
  static const String changeCountUrl =
      "https://fapi.7learn.com/api/v1/cart/changeCount";
  static const String removeFromCartUrl =
      "https://fapi.7learn.com/api/v1/cart/remove";
  static const String countCartItemsUrl =
      "https://fapi.7learn.com/api/v1/cart/count";
  static const String getCartListUrl =
      "https://fapi.7learn.com/api/v1/cart/list";
  static const String signInUrl = "https://fapi.7learn.com/api/v1/auth/token";
  static const String registerUrl =
      "https://fapi.7learn.com/api/v1/user/register";
  static const String refreshTokenUrl =
      "https://fapi.7learn.com/api/v1/auth/token";
  static const String orderSubmissionUrl =
      "https://fapi.7learn.com/api/v1/order/submit";
  static const String checkoutOrderUrl =
      "https://fapi.7learn.com/api/v1/order/checkout?order_id=";
  static const String orderHistoryUrl =
      "https://fapi.7learn.com/api/v1/order/list";
  static const String addCommentUrl =
      "https://fapi.7learn.com/api/v1/comment/add";
}
