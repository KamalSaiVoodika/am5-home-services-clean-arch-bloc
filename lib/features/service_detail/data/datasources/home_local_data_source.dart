import 'package:shared_preferences/shared_preferences.dart';

abstract class HomeLocalDataSource {
  Future<String> getSavedAddress();
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  final SharedPreferences sharedPreferences;
  HomeLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<String> getSavedAddress() async {
    return sharedPreferences.getString('cached_address') ?? '123 Default Street, NY';
  }
}