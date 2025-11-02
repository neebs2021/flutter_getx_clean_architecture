import 'package:getx_clean_arch_template/core/utils/result.dart';
import 'package:getx_clean_arch_template/features/home/domain/entities/home_data.dart';
import 'package:getx_clean_arch_template/features/home/domain/repositories/repository_template.dart';

class HomeUseCase {
  final HomeRepository repository;

  HomeUseCase(this.repository);

  Future<Result<HomeData>> execute() async {
    return await repository.getHomeData();
  }
}
