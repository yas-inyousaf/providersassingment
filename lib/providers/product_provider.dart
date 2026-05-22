import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/api_service.dart';

final productProvider = FutureProvider((ref) async {
  return ApiService().getProducts();
});