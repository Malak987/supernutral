// lib/data_layer/repository/cast_repository.dart
import 'package:super_natural/data_layer/models/show_cast.dart';
import '../web_services/character_web_services.dart';

class CastRepository {
  final CastWebService castWebService;

  CastRepository({required this.castWebService});

  /// جلب طاقم التمثيل لمسلسل معين باستخدام ID
  Future<List<ShowCast>> getShowCast(int showId) async {
    try {
      // جلب البيانات الخام من الـ Web Service
      final List<dynamic> rawCastList = await castWebService.fetchShowCast(showId);
      print('Raw Data Sample: ${rawCastList.first}'); // 👈 اعرف شكل البيانات
      // تحويل كل عنصر إلى كائن CastMember
      final List<ShowCast> castMembers = rawCastList
          .where((item) => item is Map<String, dynamic>) // تأكد إنه ماب
          .map((json) => ShowCast.fromJson(json as Map<String, dynamic>))
          .toList();

      return castMembers;
    } catch (e) {
      print('Error in Repository: $e');
      rethrow; // أو رجع قائمة فاضية: return [];
    }
  }
}