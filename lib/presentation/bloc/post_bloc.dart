import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_posts_app/core/errors/failures.dart';
import 'package:flutter_posts_app/domain/entities/post.dart';
import 'package:flutter_posts_app/domain/usecases/get_posts.dart';
import 'package:flutter_posts_app/presentation/bloc/post_event.dart';
import 'package:flutter_posts_app/presentation/bloc/post_state.dart';

@injectable
class PostBloc extends Bloc<PostEvent, PostState> {
  PostBloc(this._getPosts) : super(const PostState.initial()) {
    on<FetchPosts>(_onFetch);
    on<RefreshPosts>(_onRefresh);
  }

  final GetPosts _getPosts;
  Completer<void>? _refreshing;

  // A refresh usually returns the list already on screen, so the bloc emits no
  // new state; RefreshIndicator has to await the handler finishing, not a state
  // change, or its spinner never stops.
  Future<void> refresh() {
    _refreshing ??= Completer<void>();
    add(const PostEvent.refreshPosts());
    return _refreshing!.future;
  }

  Future<void> _onFetch(FetchPosts event, Emitter<PostState> emit) async {
    emit(const PostState.loading());
    await emit.forEach<Either<Failure, List<Post>>>(
      _getPosts(),
      onData: _toState,
    );
  }

  Future<void> _onRefresh(RefreshPosts event, Emitter<PostState> emit) async {
    try {
      await emit.forEach<Either<Failure, List<Post>>>(
        _getPosts(forceRefresh: true),
        onData: _toState,
      );
    } finally {
      _refreshing?.complete();
      _refreshing = null;
    }
  }

  PostState _toState(Either<Failure, List<Post>> result) => result.fold(
        (failure) => PostState.error(failure),
        (posts) => PostState.loaded(posts),
      );
}
