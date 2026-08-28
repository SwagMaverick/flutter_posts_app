import 'package:flutter_posts_app/core/errors/failures.dart';
import 'package:flutter_posts_app/l10n/app_localizations.dart';

extension FailureLocalization on Failure {
  String localizedMessage(AppLocalizations l10n) => switch (this) {
        ServerFailure() => l10n.errorServer,
        NetworkFailure() => l10n.errorNetwork,
        TimeoutFailure() => l10n.errorTimeout,
        CacheFailure() => l10n.errorCache,
        UnknownFailure() => l10n.errorUnknown,
      };
}
