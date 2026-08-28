import 'package:dartz/dartz.dart';
import 'package:flutter_posts_app/core/errors/failures.dart';
import 'package:flutter_posts_app/domain/entities/post.dart';
import 'package:flutter_posts_app/domain/repositories/post_repository.dart';
import 'package:flutter_posts_app/domain/usecases/get_posts.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockPostRepository extends Mock implements PostRepository {}

void main() {
  late MockPostRepository repository;
  late GetPosts useCase;

  const posts = [Post(id: 1, userId: 1, title: 't', body: 'b')];

  setUp(() {
    repository = MockPostRepository();
    useCase = GetPosts(repository);
  });

  test('emits the posts the repository provides', () async {
    when(() => repository.getPosts(forceRefresh: false))
        .thenAnswer((_) => Stream.value(const Right(posts)));

    final result = await useCase().toList();

    expect(result.single.getOrElse(() => []), posts);
    verify(() => repository.getPosts(forceRefresh: false)).called(1);
  });

  test('passes forceRefresh through to the repository', () async {
    when(() => repository.getPosts(forceRefresh: true))
        .thenAnswer((_) => Stream.value(const Right(posts)));

    await useCase(forceRefresh: true).drain<void>();

    verify(() => repository.getPosts(forceRefresh: true)).called(1);
  });

  test('propagates a failure emitted by the repository', () async {
    when(() => repository.getPosts(forceRefresh: false))
        .thenAnswer((_) => Stream.value(const Left(NetworkFailure())));

    final result = await useCase().toList();

    expect(result.single.fold((f) => f, (_) => null), isA<NetworkFailure>());
  });
}
