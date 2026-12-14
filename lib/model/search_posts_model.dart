import 'package:force_india_web/core/utils/date_formatter.dart';

import '../core/api/api_endpoints.dart';

// const String _fiSearchMediaBase = 'https://panel.forceindia.net';
const String _fiSearchMediaBase = ApiEndpoints.siteBaseUrl;

String _resolveSearchMedia(dynamic raw) {
  final clean = (raw ?? '').toString().trim().replaceAll('\\', '/');

  if (clean.isEmpty) return '$_fiSearchMediaBase/static/images/default-image.png';
  if (clean.startsWith('http://') || clean.startsWith('https://')) {
    return Uri.encodeFull(clean);
  }
  final normalized = clean.startsWith('/') ? clean : '/$clean';
  return Uri.encodeFull('$_fiSearchMediaBase$normalized');
}

String _stripSearchHtml(String raw) {
  final withoutScripts = raw
      .replaceAll(
    RegExp(r'<script[\s\S]*?</script>', caseSensitive: false),
    ' ',
  )
      .replaceAll(
    RegExp(r'<style[\s\S]*?</style>', caseSensitive: false),
    ' ',
  )
      .replaceAll(
    RegExp(r'<ins\b[^>]*>[\s\S]*?</ins>', caseSensitive: false),
    ' ',
  )
      .replaceAll(RegExp(r'\[/?caption[^\]]*\]', caseSensitive: false), ' ');

  final withoutTags = withoutScripts.replaceAll(RegExp(r'<[^>]*>'), ' ');
  return withoutTags
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'")
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

class SearchPostItem {
  final int id;
  final String title;
  final String excerpt;
  final String slug;
  final String thumbnailUrl;
  final String author;
  final String formattedDate;

  const SearchPostItem({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.slug,
    required this.thumbnailUrl,
    required this.author,
    required this.formattedDate,
  });

  String get href => slug.isNotEmpty ? '/blog/$slug' : '/';

  factory SearchPostItem.fromMap(Map<String, dynamic> m) {
    final rawDesc = (m['PR_DESCRIPTION'] ?? '').toString().trim();
    final rawContent = (m['PR_CONTENT'] ?? '').toString();
    final cleanSummary =
    rawDesc.isNotEmpty ? _stripSearchHtml(rawDesc) : _stripSearchHtml(rawContent);
    final excerpt = cleanSummary.length > 185
        ? '${cleanSummary.substring(0, 185).trimRight()}...'
        : cleanSummary;

    // Legacy:
    // final rawAuthor = (m['full_name'] ??
    //     m['PR_AUTHOR_NAME'] ??
    //     m['PR_AUTHOR'] ??
    //     '')
    //     .toString()
    //     .trim();
    String rawAuthor = '';
    for (final key in [
      'PR_POSTED_BY',
      'full_name',
      'PR_AUTHOR_NAME',
      'PR_AUTHOR',
    ]) {
      final candidate = (m[key] ?? '').toString().trim();
      if (candidate.isNotEmpty && candidate.toLowerCase() != 'null') {
        rawAuthor = candidate;
        break;
      }
    }

    final authorLabel = rawAuthor.isEmpty
        ? 'By Force India'
        : (rawAuthor.toLowerCase().startsWith('by ')
        ? rawAuthor
        : 'By $rawAuthor');

    return SearchPostItem(
      id: int.tryParse((m['PR_POST_ID'] ?? m['id'] ?? '').toString()) ?? 0,
      title: (m['PR_TITLE'] ?? '').toString().trim(),
      excerpt: excerpt,
      slug: (m['PR_SLUG'] ?? '')
          .toString()
          .trim()
          .replaceFirst(RegExp(r'^/+'), ''),
      thumbnailUrl: _resolveSearchMedia(m['PR_THUMBNAIL']),
      author: authorLabel,
      formattedDate: FiDateFormatter.monthYear(
        (m['PR_CREATED_AT'] ?? '').toString(),
      ),
    );
  }
}

class SearchPostsData {
  final String searchValue;
  final List<SearchPostItem> results;

  const SearchPostsData({
    this.searchValue = '',
    this.results = const [],
  });

  static Map<String, dynamic> _unwrap(dynamic raw) {
    if (raw is! Map) return const <String, dynamic>{};
    final map = Map<String, dynamic>.from(raw);
    if (map['DATA'] is Map) return _unwrap(map['DATA']);
    if (map['data'] is Map) return _unwrap(map['data']);
    return map;
  }

  factory SearchPostsData.fromApi(dynamic rawData) {
    final map = _unwrap(rawData);
    if (map.isEmpty) return const SearchPostsData();

    final queryVal =
    (map['search_value'] ?? map['PR_SEARCH_QUERY'] ?? '').toString().trim();

    final rawList = map['results'] is List
        ? map['results'] as List
        : (map['posts'] is List ? map['posts'] as List : const []);

    final items = rawList
        .whereType()
        .map((e) => SearchPostItem.fromMap(Map<String, dynamic>.from(e)))
        .where((item) => item.title.isNotEmpty)
        .toList();

    return SearchPostsData(
      searchValue: queryVal,
      results: items,
    );
  }
}