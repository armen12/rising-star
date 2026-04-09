import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import 'package:stablebridge/core/constants.dart';

@module
abstract class DioModule {
  @lazySingleton
  Dio get dio => Dio(
        BaseOptions(
          baseUrl: '${SBConstants.backendUrl}${SBConstants.apiVersion}',
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      )..interceptors.add(LogInterceptor(
          requestBody: true,
          responseBody: true,
        ));
}
