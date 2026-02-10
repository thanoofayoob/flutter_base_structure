import '../../../../core/utils/result.dart' hide Failure;
import '../../../../core/error/failures.dart';
import '../entities/post_entity.dart';

abstract class HomeRepository {
  Future<Result<PostEntity, Failure>> getDummyPost();
}
