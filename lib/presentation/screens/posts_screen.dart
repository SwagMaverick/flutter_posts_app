import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_posts_app/core/router/app_router.gr.dart';
import 'package:flutter_posts_app/domain/entities/post.dart';
import 'package:flutter_posts_app/l10n/app_localizations.dart';
import 'package:flutter_posts_app/presentation/bloc/post_bloc.dart';
import 'package:flutter_posts_app/presentation/bloc/post_event.dart';
import 'package:flutter_posts_app/presentation/bloc/post_state.dart';
import 'package:flutter_posts_app/presentation/l10n/failure_localization.dart';
import 'package:flutter_posts_app/presentation/widgets/post_card.dart';

@RoutePage()
class PostsScreen extends StatelessWidget {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.postsTitle)),
      body: BlocBuilder<PostBloc, PostState>(
        builder: (context, state) => switch (state) {
          PostInitial() || PostLoading() =>
            const Center(child: CircularProgressIndicator()),
          PostError(:final failure) =>
            _ErrorView(message: failure.localizedMessage(l10n)),
          PostLoaded(:final posts) => _PostList(posts: posts),
        },
      ),
    );
  }
}

class _PostList extends StatelessWidget {
  const _PostList({required this.posts});

  final List<Post> posts;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return RefreshIndicator(
      onRefresh: () => context.read<PostBloc>().refresh(),
      child: posts.isEmpty
          ? LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Center(child: Text(l10n.emptyPosts)),
                ),
              ),
            )
          : ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return PostCard(
                  post: post,
                  onTap: () => context.router.push(PostDetailsRoute(id: post.id)),
                );
              },
            ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () =>
                  context.read<PostBloc>().add(const PostEvent.fetchPosts()),
              child: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
