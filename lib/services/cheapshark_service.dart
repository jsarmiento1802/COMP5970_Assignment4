import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/deal.dart';

class CheapSharkService {
  static const _baseUrl = 'https://www.cheapshark.com/api/1.0';

  Future<Map<int, String>> fetchStores() async {
    final response = await http.get(Uri.parse('$_baseUrl/stores'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load stores');
    }

    final List<dynamic> data = json.decode(response.body);
    final storeMap = <int, String>{};
    for (final store in data) {
      final id = int.tryParse(store['storeID']?.toString() ?? '');
      final name = store['storeName']?.toString();
      if (id != null && name != null) {
        storeMap[id] = name;
      }
    }
    return storeMap;
  }

  Future<List<Deal>> fetchDeals({String? title}) async {
    final storeMap = await fetchStores();

    final queryParams = <String, String>{
      'pageSize': '30',
      'sortBy': 'Deal Rating',
    };
    if (title != null && title.isNotEmpty) {
      queryParams['title'] = title;
    }

    final uri = Uri.parse('$_baseUrl/deals').replace(queryParameters: queryParams);
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load deals');
    }

    final List<dynamic> data = json.decode(response.body);
    return data.map((json) => Deal.fromJson(json, storeMap)).toList();
  }
}
