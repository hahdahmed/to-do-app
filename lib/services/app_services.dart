import 'package:dio/dio.dart';
import 'package:to_do_app/models/product.dart';

class AppServices {
  static const String baseUrl = 'https://fakestoreapi.com/products';
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<List<ProductdataClass>> getProducts() async {
    try {
      final response = await dio.get('');
      final List data = response.data;

      return data.map((e) => ProductdataClass.fromMap(e)).toList();
    } catch (e) {
      throw Exception('Failed to load products');
      // if (response.statusCode == 200) {
      //   final List<dynamic> data = response.data;
      //   final productdataClass = data
      //       .map(
      //         (json) => ProductdataClass.fromMap(json as Map<String, dynamic>),
      //       )
      //       .toList();

      //   return productdataClass;
    }
    // } catch (e) {
    //   print(e);
    // }
    // return <ProductdataClass>[];
  }

  Future<void> deletepost(int id) async {}
}
