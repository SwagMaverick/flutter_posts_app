import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_posts_app/domain/entities/post.dart';
import 'package:flutter_posts_app/l10n/app_localizations.dart';
import 'package:flutter_posts_app/presentation/bloc/post_bloc.dart';
import 'package:flutter_posts_app/presentation/bloc/post_state.dart';

@RoutePage()
class PostDetailsScreen extends StatelessWidget {
  const PostDetailsScreen({required this.id, super.key});

  final int id;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final post = context.select<PostBloc, Post?>(
      (bloc) => switch (bloc.state) {
        PostLoaded(:final posts) => _findById(posts),
        _ => null,
      },
    );
    return Scaffold(
      appBar: AppBar(title: Text(l10n.postDetailTitle(id))),
      body: post == null
          ? Center(child: Text(l10n.errorUnknown))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.title,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.postAuthor(post.userId),
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 16),
                  Text(post.body, style: Theme.of(context).textTheme.bodyLarge),
                ],
              ),
            ),
    );
  }

  Post? _findById(List<Post> posts) {
    for (final post in posts) {
      if (post.id == id) return post;
    }
    return null;
  }
}
