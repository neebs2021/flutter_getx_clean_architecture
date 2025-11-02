import 'package:getx_clean_arch_template/features/home/data/models/home_data_model.dart';

abstract class HomeRemoteDataSource {
  Future<HomeDataModel> getHomeData();
}

abstract class HomeLocalDataSource {
  Future<HomeDataModel?> getCachedHomeData();
  Future<void> cacheHomeData(HomeDataModel data);
}
