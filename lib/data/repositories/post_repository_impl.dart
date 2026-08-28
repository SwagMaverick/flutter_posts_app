import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_posts_app/core/errors/exceptions.dart';
import 'package:flutter_posts_app/core/errors/failures.dart';
import 'package:flutter_posts_app/data/datasources/post_local_datasource.dart';
import 'package:flutter_posts_app/data/datasources/post_remote_datasource.dart';
import 'package:flutter_posts_app/domain/entities/post.dart';
import 'package:flutter_posts_app/domain/repositories/post_repository.dart';

@LazySingleton(as: PostRepository)
class PostRepositoryImpl implements PostRepository {
  PostRepositoryImpl(this._remote, this._local);

  final PostRemoteDataSource _remote;
  final PostLocalDataSource _local;

  @override
  Stream<Either<Failure, List<Post>>> getPosts({bool forceRefresh = false}) async* {
    if (!forceRefresh) {
      try {
        final cached = await _local.getPosts();
        if (cached != null && cached.isNotEmpty) {
          yield Right([for (final dto in cached) dto.toEntity()]);
        }
      } on AppException catch (e) {
        yield Left(e.toFailure());
      }
    }
    try {
      final dtos = await _remote.getPosts();
      await _local.cachePosts(dtos);
      yield Right([for (final dto in dtos) dto.toEntity()]);
    } on AppException catch (e) {
      yield Left(e.toFailure());
    }
  }
}
