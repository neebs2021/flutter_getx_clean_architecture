import 'package:getx_clean_arch_template/core/errors/exceptions.dart';
import 'package:getx_clean_arch_template/core/errors/failures.dart';
import 'package:getx_clean_arch_template/core/utils/result.dart';
import 'package:getx_clean_arch_template/features/home/data/datasources/home_data_source.dart';
import 'package:getx_clean_arch_template/features/home/domain/entities/home_data.dart';
import 'package:getx_clean_arch_template/features/home/domain/repositories/repository_template.dart';

class HomeRepositoryImpl extends HomeRepository {
  final HomeRemoteDataSource remoteDataSource;
  final HomeLocalDataSource localDataSource;

  HomeRepositoryImpl({required this.remoteDataSource, required this.localDataSource});

  @override
  Future<Result<HomeData>> getHomeData() async {
    try {
      // Try to get data from remote source
      final remoteData = await remoteDataSource.getHomeData();

      // Cache the data locally
      await localDataSource.cacheHomeData(remoteData);

      // Convert to entity and return success
      return Success(remoteData.toEntity());
    } on ServerException catch (e) {
      return FailureResult(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      // Try to get cached data if network fails
      try {
        final cachedData = await localDataSource.getCachedHomeData();
        if (cachedData != null) {
          return Success(cachedData.toEntity());
        }
      } catch (cacheException) {
        // Ignore cache exceptions here, will return network failure below
      }

      return FailureResult(NetworkFailure(message: e.message));
    } on CacheException catch (e) {
      return FailureResult(CacheFailure(message: e.message));
    } on NotFoundException catch (e) {
      return FailureResult(NotFoundFailure(message: e.message));
    } catch (e) {
      return FailureResult(UnknownFailure(message: e.toString()));
    }
  }
}
