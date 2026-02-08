// lib/data_layer/web_services/cast_web_service.dart
import 'package:dio/dio.dart';

class CastWebService {
  final Dio dio;

  CastWebService(this.dio);

  Future<List<dynamic>> fetchShowCast(int showId) async {
    try {
      Response response = await dio.get('/shows/19/cast');
      print('API Status: ${response.statusCode}');
      if (response.data is List) {
        return response.data;
      } else {
        throw Exception('Invalid response format: expected List');
      }
    } on DioException catch (e) {
      print('Network Error: ${e.message}');
      throw Exception('Failed to connect to server');
    } catch (e) {
      print('Error fetching cast: $e');
      throw Exception('Something went wrong');
    }
  }
}