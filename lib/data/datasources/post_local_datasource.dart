import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_posts_app/core/errors/exceptions.dart';
import 'package:flutter_posts_app/data/models/post_dto.dart';

abstract class PostLocalDataSource {
  Future<List<PostDto>?> getPosts();
  Future<void> cachePosts(List<PostDto> posts);
}

@LazySingleton(as: PostLocalDataSource)
class PostLocalDataSourceImpl implements PostLocalDataSource {
  PostLocalDataSourceImpl(this._prefs);

  static const _key = 'cached_posts';

  final SharedPreferences _prefs;

  @override
  Future<List<PostDto>?> getPosts() async {
    final raw = _prefs.getString(_key);
    if (raw == null) return null;
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => PostDto.fromJson(e as Map<String, dynamic>))
          .toList();
    } on FormatException {
      // A cache written by an older build can be unreadable after a model change;
      // surface it as a cache failure instead of letting the decode crash the stream.
      throw const CacheException();
    } on TypeError {
      throw const CacheException();
    }
  }

  @override
  Future<void> cachePosts(List<PostDto> posts) async {
    final raw = jsonEncode([for (final dto in posts) dto.toJson()]);
    await _prefs.setString(_key, raw);
  }
}
