import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:getx_clean_arch_template/features/home/data/datasources/home_data_source.dart';
import 'package:getx_clean_arch_template/features/home/data/datasources/home_local_data_source.dart';
import 'package:getx_clean_arch_template/features/home/data/datasources/home_remote_data_source.dart';
import 'package:getx_clean_arch_template/features/home/data/repositories/home_repository_impl.dart';
import 'package:getx_clean_arch_template/features/home/domain/repositories/repository_template.dart';
import 'package:getx_clean_arch_template/features/home/domain/usecases/usecase.dart';
import 'package:getx_clean_arch_template/features/home/presentation/controllers/home_controller.dart';

class ServiceLocator {
  static void setupControllers() {
    Get.lazyPut(() => HomeController(homeUseCase: Get.find()));
  }

  static void setupRepositories() {
    Get.lazyPut<HomeRepository>(
      () => HomeRepositoryImpl(remoteDataSource: Get.find(), localDataSource: Get.find()),
    );
  }

  static void setupDataSources() {
    // HTTP client
    Get.lazyPut(() => Dio());

    // Storage
    Get.lazyPut(() => GetStorage());

    // Remote data source
    Get.lazyPut<HomeRemoteDataSource>(() => HomeRemoteDataSourceImpl(dio: Get.find()));

    // Local data source
    Get.lazyPut<HomeLocalDataSource>(() => HomeLocalDataSourceImpl(storage: Get.find()));
  }

  static void setupUseCases() {
    Get.lazyPut(() => HomeUseCase(Get.find()));
  }

  static Future<void> init() async {
    // Initialize storage
    await GetStorage.init();

    // Setup various dependencies
    setupDataSources();
    setupRepositories();
    setupUseCases();
    setupControllers();
  }
}
