class ProductComments {
  final int? id;
  final String? title;
  final String? content;
  final String? date;
  final String? email;
  bool isPending = false;

  ProductComments({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
    required this.email,
  });

  factory ProductComments.fromJson(Map<String, dynamic> element) {
    return ProductComments(
      id: element["id"] ?? 0000,
      title: element["title"] ?? " کاربر نامشخص",
      content: element["content"] ?? "نظری ثبت نشده",
      date: element['date'] ?? "بدون تاریخ",
      email: element['auther']?['email'] ?? "بدون ایمیل",
    );
  }
}
