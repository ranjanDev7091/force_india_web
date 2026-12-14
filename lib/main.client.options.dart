// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/client.dart';

import 'package:force_india_web/pages/editions/categories_page.dart'
    deferred as _categories_page;
import 'package:force_india_web/app.dart' deferred as _app;

/// Default [ClientOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.client.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultClientOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ClientOptions get defaultClientOptions => ClientOptions(
  clients: {
    'app': ClientLoader((p) => _app.App(), loader: _app.loadLibrary),
    'categories_page': ClientLoader(
      (p) => _categories_page.CategoriesPage(
        menuSlug: p['menuSlug'] as String,
        categorySlug: p['categorySlug'] as String,
        categoryTitle: p['categoryTitle'] as String,
      ),
      loader: _categories_page.loadLibrary,
    ),
  },
);
