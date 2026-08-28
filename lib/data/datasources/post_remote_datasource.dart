import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_posts_app/core/errors/exceptions.dart';
import 'package:flutter_posts_app/data/models/post_dto.dart';

abstract class PostRemoteDataSource {
  Future<List<PostDto>> getPosts();
}

@LazySingleton(as: PostRemoteDataSource)
class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  PostRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<PostDto>> getPosts() async {
    try {
      final response = await _dio.get<List<dynamic>>('/posts');
      final data = response.data ?? const [];
      return data
          .map((e) => PostDto.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      final error = e.error;
      throw error is AppException ? error : const ServerException();
    }
  }
}
