import 'dart:async';
import 'package:dio/dio.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';
import 'package:sell_products_flutter/data/common/mock_responses.dart';

import 'package:sell_products_flutter/environment/configuration/configurations.dart';

class DioClient {
  static FutureOr<Dio> setup() async {
    final options = BaseOptions(
      responseType: ResponseType.json,
      // validateStatus: (status) {
      //   return true;
      // },
      baseUrl: Configurations.baseUrl,
    );
    final dio = Dio(options);

    /// Unified add authentication request header
    // dio.interceptors.add(AuthInterceptor());

    /// Print Log (production mode removal)
    // if (BuildConfig.get().flavor != Flavor.RELEASE) {
    //   dio.interceptors
    //       .add(LogInterceptor(requestBody: true, responseBody: true));
    // }
    final dioAdapter = DioAdapter(dio: dio, matcher: const UrlRequestMatcher());
    dioAdapter..onPost(
      'auth/login',
      (server) => server.reply(
        200,
        {'token': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJpYXQiOjE2MDU4NjM4MjAsImV4cCI6MTYwNTg3MTAyMCwicm9sZXMiOlsiUk9MRV9VU0VSIl0sInVzZXJuYW1lIjoieHh4QGdtYWlsLmNvbSJ9.sgFlOs_tgKu0ocwhjISMMWziO_j70RYbyUky1h48TSW64KpF0dqJ2xfdCO4wcX-aiu3LkOH3KV1ZgGde1XXdSthg1ODexrYE9E6txj4LdDsad4ZMsiL0MWsCn9bLoljtZRqgDK02Ya8WY40GB-iTzq850RVHW2rkOTLXpLo_jiErbgtvpIUbT7JHpc635lxPGqjfuhafQoIYT9BNHSKE9-BkUdw4RWBUGoY_ueubFFsP_I2jJ7YybfBK05r8lwwqFdY7jyfV3UMM-MG5NHgQ3yqkbu3isyT7Gdmzmc5DN4yauzgnamBocvbJ4GT2yG68z8Ap4RQxiXB_TbeqONbXo5uuwiE0aRisHe6NdaBrEUh50LAj1UJT30YoOV8ge_pTMcq_IPxZc4QZAiJZAt2rNVQkJrI9796HwO6z6Wkk6etOlcPWpdemjKhIqWhLSRtvmNESXh7cvmpXYp_4XDgmGuhFauzLPqe8GZ7XYc7ZXXh5umILIYSezw0p2yyF2R8o0Sfx6FxPusIcrtigYGbY8KJ5YBcuwnCRlFLc1l44gNFppBgPU55BJleS86GHU3aTkQQy0ooGXn2cphT7b685wlSH08d1VCR8kHT5ugPg5AibElaR6e3KWg1stKG8vbti4Ep0658rUIj8d-HvynKCosqIOdC5BAKmtOVS4rMrUSc',
        'refresh_token': 'bff58ddfc523568baa1c41df81d64ecb90badd6a0d046c25118ca81352a79e939669d61ab68e019df361d52b2c82a833e9b1a0cec3d4c852320fc27fb6812'}
      ),
    )..onPost(
      'auth/register',
      (server) => server.reply(
        200,
        {'token': 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJpYXQiOjE2MDU4NjM4MjAsImV4cCI6MTYwNTg3MTAyMCwicm9sZXMiOlsiUk9MRV9VU0VSIl0sInVzZXJuYW1lIjoieHh4QGdtYWlsLmNvbSJ9.sgFlOs_tgKu0ocwhjISMMWziO_j70RYbyUky1h48TSW64KpF0dqJ2xfdCO4wcX-aiu3LkOH3KV1ZgGde1XXdSthg1ODexrYE9E6txj4LdDsad4ZMsiL0MWsCn9bLoljtZRqgDK02Ya8WY40GB-iTzq850RVHW2rkOTLXpLo_jiErbgtvpIUbT7JHpc635lxPGqjfuhafQoIYT9BNHSKE9-BkUdw4RWBUGoY_ueubFFsP_I2jJ7YybfBK05r8lwwqFdY7jyfV3UMM-MG5NHgQ3yqkbu3isyT7Gdmzmc5DN4yauzgnamBocvbJ4GT2yG68z8Ap4RQxiXB_TbeqONbXo5uuwiE0aRisHe6NdaBrEUh50LAj1UJT30YoOV8ge_pTMcq_IPxZc4QZAiJZAt2rNVQkJrI9796HwO6z6Wkk6etOlcPWpdemjKhIqWhLSRtvmNESXh7cvmpXYp_4XDgmGuhFauzLPqe8GZ7XYc7ZXXh5umILIYSezw0p2yyF2R8o0Sfx6FxPusIcrtigYGbY8KJ5YBcuwnCRlFLc1l44gNFppBgPU55BJleS86GHU3aTkQQy0ooGXn2cphT7b685wlSH08d1VCR8kHT5ugPg5AibElaR6e3KWg1stKG8vbti4Ep0658rUIj8d-HvynKCosqIOdC5BAKmtOVS4rMrUSc',
        'refresh_token': 'bff58ddfc523568baa1c41df81d64ecb90badd6a0d046c25118ca81352a79e939669d61ab68e019df361d52b2c82a833e9b1a0cec3d4c852320fc27fb6812'}
      )
    )..onGet(
      'api/product',
      (server) => server.reply(
        200,
        MockResponses().products
      )
    )..onGet(
      'api/get-orders',
      (server) => server.reply(
        200,
        MockResponses().orders
      )
    )..onGet(
      'api/user',
      (server) => server.reply(
        200,
        MockResponses().userInformation
      )
    );

    return dio;
  }
}