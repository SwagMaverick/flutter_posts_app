import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_posts_app/core/di/injection.dart';
import 'package:flutter_posts_app/core/router/app_router.dart';
import 'package:flutter_posts_app/l10n/app_localizations.dart';
import 'package:flutter_posts_app/presentation/bloc/post_bloc.dart';
import 'package:flutter_posts_app/presentation/bloc/post_event.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(PostsApp());
}

class PostsApp extends StatelessWidget {
  PostsApp({super.key});

  final _router = getIt<AppRouter>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PostBloc>()..add(const PostEvent.fetchPosts()),
      child: MaterialApp.router(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(colorSchemeSeed: Colors.indigo),
        routerConfig: _router.config(),
      ),
    );
  }
}
