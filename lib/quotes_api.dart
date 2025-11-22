
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import './quote_model.dart';

class QuotesApi {
  static Future<Quote> getQuote(String category) async {
    // This is a placeholder API. In a real app, you would use an API 
    // that can filter by category and return a single random quote.
    final response = await http.get(Uri.parse('https://dummyjson.com/quotes'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> quotes = data['quotes'];
      
      // Since the API doesn't filter, we pick a random quote from the list.
      final randomQuote = quotes[Random().nextInt(quotes.length)];
      
      return Quote.fromJson(randomQuote);
    } else {
      throw Exception('Failed to load quote');
    }
  }
}
