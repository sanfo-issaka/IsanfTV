import 'package:dio/dio.dart';

import '../../../core/constants/app_constants.dart';

class M3uRemoteSource {
  final Dio _dio;

  M3uRemoteSource({Dio? dio})
      : _dio = dio ??
            Dio(BaseOptions(
              connectTimeout: AppConstants.httpTimeout,
              receiveTimeout: const Duration(seconds: 60),
            ));

  Future<String> fetchPlaylist(String url) async {
    final response = await _dio.get<String>(
      url,
      options: Options(
        responseType: ResponseType.plain,
        headers: {
          'Accept': '*/*',
        },
      ),
    );

    if (response.data == null || response.data!.isEmpty) {
      throw Exception('Empty playlist response');
    }

    return response.data!;
  }
}
