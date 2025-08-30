import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import '../models/weather_model.dart';
import '../../core/constants/app_constants.dart';

part 'weather_api.g.dart';

@RestApi(baseUrl: AppConstants.openWeatherBaseUrl)
abstract class WeatherApi {
  factory WeatherApi(Dio dio, {String baseUrl}) = _WeatherApi;

  @GET('/weather')
  Future<Map<String, dynamic>> getWeather(
      @Query('q') String city,
      @Query('appid') String apiKey,
      @Query('units') String units,
      @Query('lang') String language,
      );
}