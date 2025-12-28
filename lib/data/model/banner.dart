class BannerSlider {
  final int id;
  final String image;

  BannerSlider({required this.id, required this.image});

  factory BannerSlider.fromJson(Map<String, dynamic> element) {
    return BannerSlider(id: element['id'] ?? 0, image: element['image'] ?? "");
  }
}
