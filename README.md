# flutter_posts_app

Posts list backed by the [JSONPlaceholder](https://jsonplaceholder.typicode.com/posts) API,
with a post details screen. Cache-first loading, pull-to-refresh, English and Russian.

## Stack

Dio · flutter_bloc · freezed · json_serializable · get_it + injectable · auto_route ·
shared_preferences · intl · dartz · mocktail

Layered architecture: `data` / `domain` / `presentation`, shared `core`.

## Run

```
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Codegen

`freezed`, `json_serializable`, `injectable`, and `auto_route` are code-generated and not
committed. Regenerate after changing any annotated class:

```
dart run build_runner build --delete-conflicting-outputs
```

or keep it running during development:

```
dart run build_runner watch --delete-conflicting-outputs
```

Localizations are generated from `lib/l10n/*.arb` on `flutter pub get` / `flutter run`.

## Test

```
flutter test
```
