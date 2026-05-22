import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {
  Future<List<ProductModel>> getProducts() async {
    var response = await http.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );

    List data = jsonDecode(response.body);

    return data.map((e) => ProductModel.fromJson(e)).toList();
  }
}