import 'dart:convert';
import 'dart:io';
import 'package:shelf/shelf.dart';
import 'api_endpoints.dart';

Future<Response> handleForceApiProxy(Request request, String subPath) async {
  if (request.method.toUpperCase() == 'OPTIONS') {
    return Response.ok('');
  }

  final query = request.url.query.isNotEmpty ? '?${request.url.query}' : '';
  final targetUri = Uri.parse('${ApiEndpoints.upstreamBaseUrl}/$subPath$query');

  final client = HttpClient();
  try {
    final upstreamReq = await client.openUrl(request.method, targetUri);

    final contentType = request.headers['content-type'];
    if (contentType != null && contentType.isNotEmpty) {
      upstreamReq.headers.set(HttpHeaders.contentTypeHeader, contentType);
    }
    upstreamReq.headers.set(HttpHeaders.acceptHeader, 'application/json');

    // 1. Browser ki cookies (sessionid) ko Django tak forward karein
    final incomingCookie = request.headers['cookie'];
    if (incomingCookie != null && incomingCookie.isNotEmpty) {
      upstreamReq.headers.set(HttpHeaders.cookieHeader, incomingCookie);
    }

    // Exact Content-Length ke saath body bhejein (JSON + multipart dono safe)
    final bodyBytes = <int>[];
    await for (final chunk in request.read()) {
      bodyBytes.addAll(chunk);
    }
    upstreamReq.contentLength = bodyBytes.length;
    if (bodyBytes.isNotEmpty) {
      upstreamReq.add(bodyBytes);
    }

    final upstreamRes = await upstreamReq.close();
    final resBytes = <int>[];
    await for (final chunk in upstreamRes) {
      resBytes.addAll(chunk);
    }

    final resContentType = upstreamRes.headers.contentType?.toString() ??
        'application/json; charset=utf-8';

    final responseHeaders = <String, Object>{
      HttpHeaders.contentTypeHeader: resContentType,
    };

    // 2. Django ke Set-Cookie (sessionid) ko browser tak wapas bhejein
    final rawSetCookies = upstreamRes.headers[HttpHeaders.setCookieHeader];
    if (rawSetCookies != null && rawSetCookies.isNotEmpty) {
      final isHttps = request.requestedUri.scheme == 'https';
      final cleanedCookies = rawSetCookies.map((cookie) {
        var c = cookie
            .replaceAll(RegExp(r';\s*Domain=[^;]+', caseSensitive: false), '')
            .replaceAll(RegExp(r'Path=[^;]+', caseSensitive: false), 'Path=/');
        if (!isHttps) {
          c = c
              .replaceAll(RegExp(r';\s*Secure\b', caseSensitive: false), '')
              .replaceAll(
            RegExp(r'SameSite\s*=\s*None', caseSensitive: false),
            'SameSite=Lax',
          );
        }
        return c;
      }).toList();

      responseHeaders[HttpHeaders.setCookieHeader] = cleanedCookies;
    }

    return Response(
      upstreamRes.statusCode,
      body: resBytes,
      headers: responseHeaders,
    );
  } catch (e) {
    return Response.internalServerError(
      body: jsonEncode({
        'STATUS': 'FAILURE',
        'MESSAGE': 'Proxy error: $e',
        'DATA': [],
      }),
      headers: {
        HttpHeaders.contentTypeHeader: 'application/json; charset=utf-8',
      },
    );
  } finally {
    client.close(force: true);
  }
}