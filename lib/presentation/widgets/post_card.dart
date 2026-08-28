import 'package:flutter/material.dart';

import 'package:flutter_posts_app/domain/entities/post.dart';
import 'package:flutter_posts_app/l10n/app_localizations.dart';

class PostCard extends StatelessWidget {
  const PostCard({required this.post, required this.onTap, super.key});

  final Post post;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(post.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(post.body, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: Text(
          l10n.postAuthor(post.userId),
          style: Theme.of(context).textTheme.labelSmall,
        ),
        onTap: onTap,
      ),
    );
  }
}
