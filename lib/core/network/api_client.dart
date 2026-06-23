import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:boilerplate/features/user/data/user_info.dart';

class ApiClient {
  ApiClient({HttpClient? httpClient})
    : _httpClient = httpClient ?? HttpClient();

  static final Uri _loginUri = Uri.parse('http://localhost:8080/api/v1/login');
  static final Uri _userInfoUri = Uri.parse(
    'http://localhost:8080/api/v1/users/info',
  );

  final HttpClient _httpClient;

  String? authToken;
  VoidCallback? onUnauthorized;

  void close() {
    _httpClient.close(force: true);
  }

  Future<String> login({required String phone, required String code}) async {
    final json = await _requestJson(
      'POST',
      _loginUri,
      body: <String, String>{'phone': phone, 'code': code},
      requiresAuth: false,
    );

    final token = _readString(json, const [
      ['data', 'token'],
      ['data', 'accessToken'],
      ['token'],
      ['accessToken'],
    ]);

    if (token == null || token.isEmpty) {
      throw const ApiException('登录响应缺少 token');
    }

    return token;
  }

  Future<UserInfo> fetchUserInfo() async {
    final json = await _requestJson('GET', _userInfoUri);
    final data = json['data'];

    if (data is Map<String, dynamic>) {
      return UserInfo.fromJson(data);
    }

    return UserInfo.fromJson(json);
  }

  Future<Map<String, dynamic>> _requestJson(
    String method,
    Uri uri, {
    Map<String, dynamic>? body,
    bool requiresAuth = true,
  }) async {
    final request = await _httpClient.openUrl(method, uri);
    request.headers.contentType = ContentType.json;
    request.headers.set(HttpHeaders.acceptHeader, ContentType.json.mimeType);

    if (requiresAuth && authToken != null) {
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $authToken');
    }

    if (body != null) {
      request.write(jsonEncode(body));
    }

    final response = await request.close().timeout(const Duration(seconds: 12));
    final responseBody = await utf8.decodeStream(response);

    if (response.statusCode == HttpStatus.unauthorized) {
      onUnauthorized?.call();
      throw const UnauthorizedException();
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException('请求失败：${response.statusCode}');
    }

    if (responseBody.isEmpty) {
      return <String, dynamic>{};
    }

    final decoded = jsonDecode(responseBody);
    if (decoded is Map<String, dynamic>) {
      final code = decoded['code'];
      if (code == 401) {
        onUnauthorized?.call();
        throw const UnauthorizedException();
      }

      return decoded;
    }

    throw const ApiException('响应格式错误');
  }

  String? _readString(
    Map<String, dynamic> json,
    List<List<String>> candidatePaths,
  ) {
    for (final path in candidatePaths) {
      Object? value = json;
      for (final key in path) {
        if (value is! Map<String, dynamic>) {
          value = null;
          break;
        }
        value = value[key];
      }

      if (value is String) {
        return value;
      }
    }

    return null;
  }
}

typedef VoidCallback = void Function();

class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class UnauthorizedException extends ApiException {
  const UnauthorizedException() : super('登录已过期，请重新登录');
}
