
import 'package:am5_home_services_clean_arch_bloc/core/storage/hive_storage.dart';
import 'package:hive/hive.dart';

abstract class HomeLocalDataSource {
  Future<String> getCachedAddress();
  Future<void> cacheAddress(String address);
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  // Using the location box instance from your HiveStorage configuration
  final Box _locationBox;

  HomeLocalDataSourceImpl({Box? locationBox}) 
      : _locationBox = locationBox ?? HiveStorage.getLocationBox();

  @override
  Future<String> getCachedAddress() async {
    return _locationBox.get('address', defaultValue: 'Hyderabad, India');
  }

  @override
  Future<void> cacheAddress(String address) async {
    await _locationBox.put('address', address);
  }
}