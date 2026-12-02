
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Alamat backend Qiyyama Bird Shop
  static const String baseUrl = 'http://localhost:3000';

  // MENGAMBIL SEMUA PRODUK DARI DATABASE AIVEN
  static Future<List<dynamic>> getProducts() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/products'),
      );

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);

        return result['data'] ?? [];
      } else {
        throw Exception(
          'Gagal mengambil produk: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Kesalahan mengambil produk: $e');
    }
  }
}
