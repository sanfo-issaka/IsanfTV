import 'dart:io';

import 'package:dio/dio.dart';

import '../../../core/constants/app_constants.dart';

class EpgRemoteSource {
  final Dio _dio;

  EpgRemoteSource({Dio? dio})
      : _dio = dio ??
            Dio(BaseOptions(
              connectTimeout: AppConstants.httpTimeout,
              receiveTimeout: const Duration(seconds: 120),
            ));

  Future<String> fetchEpg(String url) async {
    final response = await _dio.get<String>(
      url,
      options: Options(
        responseType: ResponseType.plain,
        headers: {
          'Accept': 'application/xml, text/xml, */*',
          'Accept-Encoding': 'gzip, deflate',
        },
      ),
    );

    if (response.data == null || response.data!.isEmpty) {
      throw Exception('Empty EPG response');
    }

    return response.data!;
  }
}
