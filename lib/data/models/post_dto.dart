import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_posts_app/domain/entities/post.dart';

part 'post_dto.freezed.dart';
part 'post_dto.g.dart';

@freezed
abstract class PostDto with _$PostDto {
  const PostDto._();

  const factory PostDto({
    required int id,
    required int userId,
    required String title,
    required String body,
  }) = _PostDto;

  factory PostDto.fromJson(Map<String, dynamic> json) => _$PostDtoFromJson(json);

  Post toEntity() => Post(id: id, userId: userId, title: title, body: body);
}
