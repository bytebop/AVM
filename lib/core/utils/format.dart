import 'package:intl/intl.dart';

class Fmt {
  static String ml(num v) => "${v.round()} mL";
  static String mlph(num v) => "${v.toStringAsFixed(0)} mL/h";
  static String kg(num v) => "${v.toStringAsFixed(1)} kg";
  static String cm(num v) => "${v.toStringAsFixed(0)} cm";
  static String hm(DateTime dt) => DateFormat.Hm().format(dt);
  static String ymd(DateTime dt) => DateFormat('yyyy-MM-dd').format(dt);
}