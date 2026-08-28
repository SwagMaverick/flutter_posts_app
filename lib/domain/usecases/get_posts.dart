import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_posts_app/core/errors/failures.dart';
import 'package:flutter_posts_app/domain/entities/post.dart';
import 'package:flutter_posts_app/domain/repositories/post_repository.dart';

@injectable
class GetPosts {
  GetPosts(this._repository);

  final PostRepository _repository;

  Stream<Either<Failure, List<Post>>> call({bool forceRefresh = false}) {
    return _repository.getPosts(forceRefresh: forceRefresh);
  }
}
