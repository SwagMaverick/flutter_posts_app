import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_posts_app/core/errors/failures.dart';
import 'package:flutter_posts_app/domain/entities/post.dart';
import 'package:flutter_posts_app/domain/usecases/get_posts.dart';
import 'package:flutter_posts_app/presentation/bloc/post_bloc.dart';
import 'package:flutter_posts_app/presentation/bloc/post_event.dart';
import 'package:flutter_posts_app/presentation/bloc/post_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetPosts extends Mock implements GetPosts {}

void main() {
  late MockGetPosts getPosts;

  const posts = [Post(id: 1, userId: 1, title: 't', body: 'b')];
  const freshPosts = [
    Post(id: 1, userId: 1, title: 't', body: 'b'),
    Post(id: 2, userId: 2, title: 't2', body: 'b2'),
  ];

  setUp(() => getPosts = MockGetPosts());

  group('fetchPosts', () {
    blocTest<PostBloc, PostState>(
      'emits [loading, loaded] in order on success',
      setUp: () => when(() => getPosts()).thenAnswer(
        (_) => Stream.value(const Right(posts)),
      ),
      build: () => PostBloc(getPosts),
      act: (bloc) => bloc.add(const PostEvent.fetchPosts()),
      expect: () => const [
        PostState.loading(),
        PostState.loaded(posts),
      ],
    );

    blocTest<PostBloc, PostState>(
      'emits [loading, error] in order when the use case fails',
      setUp: () => when(() => getPosts()).thenAnswer(
        (_) => Stream.value(const Left(ServerFailure())),
      ),
      build: () => PostBloc(getPosts),
      act: (bloc) => bloc.add(const PostEvent.fetchPosts()),
      expect: () => const [
        PostState.loading(),
        PostState.error(ServerFailure()),
      ],
    );
  });

  blocTest<PostBloc, PostState>(
    'refreshPosts emits loaded with fresh posts and no loading state',
    setUp: () => when(() => getPosts(forceRefresh: true)).thenAnswer(
      (_) => Stream.value(const Right(freshPosts)),
    ),
    build: () => PostBloc(getPosts),
    seed: () => const PostState.loaded(posts),
    act: (bloc) => bloc.add(const PostEvent.refreshPosts()),
    expect: () => const [PostState.loaded(freshPosts)],
  );

  test('refresh() completes even when the refreshed list is unchanged', () async {
    when(() => getPosts()).thenAnswer((_) => Stream.value(const Right(posts)));
    when(() => getPosts(forceRefresh: true))
        .thenAnswer((_) => Stream.value(const Right(posts)));
    final bloc = PostBloc(getPosts);
    addTearDown(bloc.close);

    bloc.add(const PostEvent.fetchPosts());
    await bloc.stream.firstWhere((s) => s is PostLoaded);

    await bloc.refresh().timeout(const Duration(seconds: 1));

    expect(bloc.state, const PostState.loaded(posts));
  });
}
