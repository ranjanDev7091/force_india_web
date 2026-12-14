class NavMenuItem {
  final String name;
  final String slug;
  final String parentSlug;
  final bool hasMenuCategory;
  final List<NavMenuItem> subItems;

  const NavMenuItem({
    required this.name,
    required this.slug,
    this.parentSlug = '',
    this.hasMenuCategory = false,
    this.subItems = const [],
  });

  String get href {
    if (slug.isEmpty) return '/';
    if (parentSlug.isNotEmpty) return '/category/$parentSlug/$slug';
    return '/category/$slug';
  }

  bool get hasSubMenu => subItems.isNotEmpty || hasMenuCategory;

  factory NavMenuItem.fromApi(Map<String, dynamic> map) {
    final name = (map['PR_NAME'] ?? '').toString().trim();
    final slug = (map['PR_SLUG'] ?? '').toString().trim();
    final rawHasCat = map['PR_HAS_MENU_CATEGORY'];
    final hasCat =
        rawHasCat == 1 || rawHasCat == true || rawHasCat?.toString() == '1';

    final rawSubs = map['menu_categories'] ??
        map['sub_categories'] ??
        map['categories'] ??
        map['sub_menus'] ??
        map['children'];

    final parsedSubs = <NavMenuItem>[];
    if (rawSubs is List) {
      for (final sub in rawSubs.reversed) {
        if (sub is Map) {
          final subMap = Map<String, dynamic>.from(sub);
          final subName =
          (subMap['PR_CATEGORY_NAME'] ?? subMap['PR_NAME'] ?? '')
              .toString()
              .trim();
          final subSlug =
          (subMap['PR_CATEGORY_SLUG'] ?? subMap['PR_SLUG'] ?? '')
              .toString()
              .trim();
          if (subName.isNotEmpty) {
            parsedSubs.add(
              NavMenuItem(
                name: subName,
                slug: subSlug,
                parentSlug: slug,
              ),
            );
          }
        }
      }
    }

    return NavMenuItem(
      name: name,
      slug: slug,
      hasMenuCategory: hasCat || parsedSubs.isNotEmpty,
      subItems: parsedSubs,
    );
  }
}