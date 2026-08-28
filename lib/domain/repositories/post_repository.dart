import 'package:dartz/dartz.dart';

import 'package:flutter_posts_app/core/errors/failures.dart';
import 'package:flutter_posts_app/domain/entities/post.dart';

abstract class PostRepository {
  Stream<Either<Failure, List<Post>>> getPosts({bool forceRefresh = false});
}
