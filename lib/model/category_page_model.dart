
import 'package:force_india_web/core/utils/date_formatter.dart';

import '../core/api/api_endpoints.dart';

class CategoryPostItem {
  final int id;
  final String title;
  final String description;
  final String slug;
  final String thumbnail;
  final bool isPaid;
  final String createdAt;
  final String author;

  const CategoryPostItem({
    required this.id,
    required this.title,
    required this.description,
    required this.slug,
    required this.thumbnail,
    required this.isPaid,
    required this.createdAt,
    this.author = 'By Force India',
  });

  // Legacy: String get href => '/news/$slug';
  String get href {
    final clean = slug.trim().replaceFirst(RegExp(r'^/+'), '');
    return clean.isNotEmpty ? '/blog/$clean' : '/';
  }

  // String get fullThumbnailUrl {
  //   final clean = thumbnail.trim().replaceAll('\\', '/');
  //   if (clean.isEmpty) {
  //     return 'https://panel.forceindia.net/static/images/default-image.png';
  //   }
  //   if (clean.startsWith('http://') || clean.startsWith('https://')) {
  //     return Uri.encodeFull(clean);
  //   }
  //   return Uri.encodeFull(
  //     'https://panel.forceindia.net${clean.startsWith('/') ? '' : '/'}$clean',
  //   );
  // }

  String get fullThumbnailUrl {
    final clean = thumbnail.trim().replaceAll('\\', '/');
    if (clean.isEmpty) {
      // return 'https://panel.forceindia.net/static/images/default-image.png';
      return ApiEndpoints.mediaUrl('/static/images/default-image.png');
    }
    if (clean.startsWith('http://') || clean.startsWith('https://')) {
      return Uri.encodeFull(clean);
    }
    // return Uri.encodeFull(
    //   'https://panel.forceindia.net${clean.startsWith('/') ? '' : '/'}$clean',
    // );
    return Uri.encodeFull(ApiEndpoints.mediaUrl(clean));
  }

  String get formattedDate => FiDateFormatter.monthYear(createdAt);

  factory CategoryPostItem.fromApi(Map<String, dynamic> map) {
    String rawAuthor = '';
    for (final key in [
      'PR_POSTED_BY',
      'PR_AUTHOR_NAME',
      'PR_AUTHOR',
      'author_name',
      'author',
    ]) {
      final val = map[key];
      final candidate = val is Map
          ? (val['PR_NAME'] ?? val['name'] ?? '').toString().trim()
          : (val ?? '').toString().trim();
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

    return CategoryPostItem(
      id: int.tryParse((map['PR_POST_ID'] ?? map['id'] ?? '').toString()) ?? 0,
      title: (map['PR_TITLE'] ?? map['title'] ?? '').toString().trim(),
      description:
      (map['PR_DESCRIPTION'] ?? map['description'] ?? '').toString().trim(),
      slug: (map['PR_SLUG'] ?? map['slug'] ?? '').toString().trim(),
      thumbnail: (map['PR_THUMBNAIL'] ?? map['PR_IMAGE'] ?? '')
          .toString()
          .trim(),
      isPaid: map['PR_IS_PAID'] == true || map['PR_IS_PAID'] == 1,
      createdAt:
      (map['PR_CREATED_AT'] ?? map['created_at'] ?? '').toString().trim(),
      author: authorLabel,
    );
  }
}

class CategoryPageData {
  final String menuName;
  final String menuSlug;
  final String categoryName;
  final String categorySlug;
  final List<CategoryPostItem> posts;

  const CategoryPageData({
    required this.menuName,
    required this.menuSlug,
    required this.categoryName,
    required this.categorySlug,
    required this.posts,
  });

  static Map<String, dynamic> _unwrap(Map<String, dynamic> raw) {
    if (raw['DATA'] is Map) {
      return _unwrap(Map<String, dynamic>.from(raw['DATA'] as Map));
    }
    if (raw['data'] is Map) {
      return _unwrap(Map<String, dynamic>.from(raw['data'] as Map));
    }
    return raw;
  }

  factory CategoryPageData.fromApi(dynamic rawData) {
    if (rawData is List) {
      final parsedPosts = rawData
          .whereType()
          .map((item) => CategoryPostItem.fromApi(Map<String, dynamic>.from(item)))
          .where((post) => post.title.isNotEmpty)
          .toList();
      return CategoryPageData(
        menuName: '',
        menuSlug: '',
        categoryName: '',
        categorySlug: '',
        posts: parsedPosts,
      );
    }

    if (rawData is! Map) {
      return const CategoryPageData(
        menuName: '',
        menuSlug: '',
        categoryName: '',
        categorySlug: '',
        posts: [],
      );
    }

    final data = _unwrap(Map<String, dynamic>.from(rawData));

    String mName = '';
    String mSlug = '';
    final menuRaw = data['menu'];
    if (menuRaw is List && menuRaw.isNotEmpty && menuRaw.first is Map) {
      final m = Map<String, dynamic>.from(menuRaw.first as Map);
      mName = (m['PR_NAME'] ?? '').toString().trim();
      mSlug = (m['PR_SLUG'] ?? '').toString().trim();
    } else if (menuRaw is Map) {
      final m = Map<String, dynamic>.from(menuRaw);
      mName = (m['PR_NAME'] ?? '').toString().trim();
      mSlug = (m['PR_SLUG'] ?? '').toString().trim();
    }

    String cName = '';
    String cSlug = '';
    final catRaw = data['category'];
    if (catRaw is Map) {
      final c = Map<String, dynamic>.from(catRaw);
      cName = (c['PR_NAME'] ?? '').toString().trim();
      cSlug = (c['PR_SLUG'] ?? '').toString().trim();
    } else if (catRaw is List && catRaw.isNotEmpty && catRaw.first is Map) {
      final c = Map<String, dynamic>.from(catRaw.first as Map);
      cName = (c['PR_NAME'] ?? '').toString().trim();
      cSlug = (c['PR_SLUG'] ?? '').toString().trim();
    }

    if (cName.isEmpty) {
      cName = (data['PR_NAME'] ?? mName).toString().trim();
    }

    final parsedPosts = <CategoryPostItem>[];
    dynamic postsRaw;
    for (final key in ['posts', 'category_posts', 'articles', 'blogs', 'items']) {
      if (data[key] is List) {
        postsRaw = data[key];
        break;
      }
    }

    if (postsRaw is List) {
      for (final item in postsRaw) {
        if (item is Map) {
          final post = CategoryPostItem.fromApi(Map<String, dynamic>.from(item));
          if (post.title.isNotEmpty) {
            parsedPosts.add(post);
          }
        }
      }
    }

    return CategoryPageData(
      menuName: mName,
      menuSlug: mSlug,
      categoryName: cName,
      categorySlug: cSlug,
      posts: parsedPosts,
    );
  }
}