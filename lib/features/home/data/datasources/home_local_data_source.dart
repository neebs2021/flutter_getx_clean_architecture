import 'dart:convert';

import 'package:getx_clean_arch_template/core/errors/exceptions.dart';
import 'package:getx_clean_arch_template/features/home/data/datasources/home_data_source.dart';
import 'package:getx_clean_arch_template/features/home/data/models/home_data_model.dart';
import 'package:get_storage/get_storage.dart';

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  final GetStorage storage;
  static const String _homeDataKey = 'home_data';
  static const String _homeDataTimestampKey = 'home_data_timestamp';
  static const Duration _cacheDuration = Duration(hours: 1);

  HomeLocalDataSourceImpl({required this.storage});

  @override
  Future<HomeDataModel?> getCachedHomeData() async {
    try {
      final timestamp = storage.read<int>(_homeDataTimestampKey);
      if (timestamp == null) return null;

      final cacheAge = DateTime.now().millisecondsSinceEpoch - timestamp;
      if (cacheAge > _cacheDuration.inMilliseconds) {
        // Cache is expired, remove it
        await storage.remove(_homeDataKey);
        await storage.remove(_homeDataTimestampKey);
        return null;
      }

      final data = storage.read<String>(_homeDataKey);
      if (data == null) return null;

      final jsonData = json.decode(data) as Map<String, dynamic>;
      return HomeDataModel.fromJson(jsonData);
    } catch (e) {
      throw CacheException(message: 'Failed to read cached home data: ${e.toString()}');
    }
  }

  @override
  Future<void> cacheHomeData(HomeDataModel data) async {
    try {
      final jsonData = json.encode(data.toJson());
      await storage.write(_homeDataKey, jsonData);
      await storage.write(_homeDataTimestampKey, DateTime.now().millisecondsSinceEpoch);
    } catch (e) {
      throw CacheException(message: 'Failed to cache home data: ${e.toString()}');
    }
  }
}
