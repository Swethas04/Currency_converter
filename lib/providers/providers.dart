import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/conversion_params.dart';

// 💱 Currency Conversion Provider (HTTP - 100% Working)
final conversionProvider = FutureProvider.family<double, ConversionParams>((
  ref,
  params,
) async {
  final url = Uri.parse(
    'https://open.er-api.com/v6/latest/${params.baseCurrency}',
  );
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    if (data['result'] != 'success') {
      throw Exception('API error: ${data['error-type']}');
    }
    final rate = data['rates'][params.targetCurrency];
    if (rate != null) return (rate as num).toDouble();
    throw Exception('Currency ${params.targetCurrency} not found');
  }
  throw Exception('Failed to load conversion rates');
});
