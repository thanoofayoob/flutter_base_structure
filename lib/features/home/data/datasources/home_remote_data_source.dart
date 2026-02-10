import 'package:dio/dio.dart';
import '../../../../core/error/exceptions.dart';
import '../models/post_model.dart';

abstract class HomeRemoteDataSource {
  Future<PostModel> getDummyPost();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final Dio dio;

  HomeRemoteDataSourceImpl({required this.dio});

  @override
  Future<PostModel> getDummyPost() async {
    try {
      // Using JSONPlaceholder for dummy data as planned
      final response = await dio.get(
        'https://jsonplaceholder.typicode.com/posts/1',
      );

      if (response.statusCode == 200) {
        return PostModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to load post: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Unknown Dio Error');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
