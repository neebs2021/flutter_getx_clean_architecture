import 'package:getx_clean_arch_template/core/utils/result.dart';
import 'package:getx_clean_arch_template/features/home/domain/entities/home_data.dart';

abstract class HomeRepository {
  Future<Result<HomeData>> getHomeData();
}
