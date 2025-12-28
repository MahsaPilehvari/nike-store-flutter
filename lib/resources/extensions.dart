import 'package:intl/intl.dart';

extension LablePrice on String {
  String get addLable => "$this تومان";
}

extension IntExtension on int {
  String get separateWithColon {
    final numberFormat = NumberFormat.decimalPattern();
    return numberFormat.format(this);
  }
}
