import '../../../../core/utils/result.dart' as res;
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<res.Result<PostEntity, Failure>> getDummyPost() async {
    try {
      final remotePost = await remoteDataSource.getDummyPost();
      return res.Success(remotePost);
    } on ServerException catch (e) {
      return res.Failure(ServerFailure(e.message));
    } catch (e) {
      return res.Failure(ServerFailure(e.toString()));
    }
  }
}
