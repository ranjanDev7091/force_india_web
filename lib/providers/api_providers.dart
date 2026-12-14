//
//
// import 'dart:async';
// import 'package:jaspr/jaspr.dart';
// import 'package:jaspr_riverpod/jaspr_riverpod.dart';
// import '../core/api/dio_client.dart';
// import '../repositories/force_api_repository.dart';
//
// final dioClientProvider = Provider<DioClient>((ref) {
//   return DioClient();
// });
//
// final forceApiRepoProvider = Provider<ForceApiRepository>((ref) {
//   return ForceApiRepository(ref.watch(dioClientProvider));
// });
//
// final menuProvider = FutureProvider<List>((ref) {
//   if (!kIsWeb) {
//     return Completer<List>().future;
//   }
//
//   return () async {
//     try {
//       final res = await ref.read(forceApiRepoProvider).getMenu();
//       if (res.success && res.data is List) {
//         return (res.data as List)
//             .whereType()
//             .map((e) => Map<String, dynamic>.from(e))
//             .toList();
//       }
//     } catch (_) {}
//     return const [];
//   }();
// });

import 'dart:async';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import '../core/api/dio_client.dart';
import '../repositories/force_api_repository.dart';

final dioClientProvider = Provider<DioClient>((ref) {
  return DioClient();
});

final forceApiRepoProvider = Provider<ForceApiRepository>((ref) {
  return ForceApiRepository(ref.watch(dioClientProvider));
});

List? _cachedMenuList;
Future<List>? _inFlightMenuFuture;

/// Synchronous fallback so navbar never flashes empty during route switches
List get cachedMenuData =>
    _cachedMenuList ?? const [];

final menuProvider = FutureProvider<List>((ref) {
  if (!kIsWeb) {
    return Completer<List>().future;
  }

  // Already fetched -> zero network call
  if (_cachedMenuList != null && _cachedMenuList!.isNotEmpty) {
    return Future.value(_cachedMenuList!);
  }

  // Share same in-flight request -> prevents parallel duplicate hits
  _inFlightMenuFuture ??= () async {
    try {
      final res = await ref.read(forceApiRepoProvider).getMenu();
      if (res.success && res.data is List) {
        final parsed = (res.data as List)
            .whereType()
            .map((e) => Map<String, dynamic>.from(e))
            .toList();
        if (parsed.isNotEmpty) {
          _cachedMenuList = parsed;
          return parsed;
        }
      }
    } catch (_) {
      // ignore and allow retry on next read
    } finally {
      if (_cachedMenuList == null || _cachedMenuList!.isEmpty) {
        _inFlightMenuFuture = null;
      }
    }
    return _cachedMenuList ?? const [];
  }();

  return _inFlightMenuFuture!;
});