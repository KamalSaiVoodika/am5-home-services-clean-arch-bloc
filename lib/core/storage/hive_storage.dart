import 'package:hive_flutter/hive_flutter.dart';

class HiveStorage {
  static const String cartBoxName = 'cart_box';
  static const String locationBoxName = 'location_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(cartBoxName);
    await Hive.openBox(locationBoxName);
  }

  static Box getCartBox() => Hive.box(cartBoxName);
  static Box getLocationBox() => Hive.box(locationBoxName);
}