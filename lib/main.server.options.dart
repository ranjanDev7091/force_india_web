// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:force_india_web/constants/theme.dart' as _theme;
import 'package:force_india_web/pages/editions/categories_page.dart'
    as _categories_page;
import 'package:force_india_web/app.dart' as _app;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {
    _app.App: ClientTarget<_app.App>('app'),
    _categories_page.CategoriesPage:
        ClientTarget<_categories_page.CategoriesPage>(
          'categories_page',
          params: __categories_pageCategoriesPage,
        ),
  },
  styles: () => [..._theme.styles],
);

Map<String, Object?> __categories_pageCategoriesPage(
  _categories_page.CategoriesPage c,
) => {
  'menuSlug': c.menuSlug,
  'categorySlug': c.categorySlug,
  'categoryTitle': c.categoryTitle,
};
