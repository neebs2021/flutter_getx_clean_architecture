import 'package:dio/dio.dart';
import 'package:getx_clean_arch_template/core/errors/exceptions.dart';
import 'package:getx_clean_arch_template/features/home/data/datasources/home_data_source.dart';
import 'package:getx_clean_arch_template/features/home/data/models/home_data_model.dart';

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final Dio dio;

  HomeRemoteDataSourceImpl({required this.dio});

  @override
  Future<HomeDataModel> getHomeData() async {
    try {
      // For demo purposes, I'm simulating an API call
      // In a real app, this would be something like:
      // final response = await dio.get('/home'); (if using dio)

      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1));

      // Mock response data
      final mockData = {
        'title': 'Welcome to Flutter GetX Template',
        'description':
            'This is a comprehensive Flutter template with GetX, Go Router, and Clean Architecture. It includes theming, state management, routing, and a complete project structure.',
      };

      return HomeDataModel.fromJson(mockData);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw NotFoundException(message: 'Home data not found');
      } else if (e.response?.statusCode == 500) {
        throw ServerException(message: 'Server error occurred', statusCode: e.response?.statusCode);
      } else {
        throw NetworkException(message: 'Network error: ${e.message}');
      }
    } catch (e) {
      throw ServerException(message: 'Unexpected error: ${e.toString()}');
    }
  }
}
