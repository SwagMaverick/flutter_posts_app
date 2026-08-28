import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_posts_app/core/errors/failures.dart';
import 'package:flutter_posts_app/domain/entities/post.dart';

part 'post_state.freezed.dart';

@freezed
sealed class PostState with _$PostState {
  const factory PostState.initial() = PostInitial;
  const factory PostState.loading() = PostLoading;
  const factory PostState.loaded(List<Post> posts) = PostLoaded;
  const factory PostState.error(Failure failure) = PostError;
}
