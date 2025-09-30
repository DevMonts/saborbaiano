import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:saborbaiano/data/models/rating_model.dart';

class RatingsController {
  static const String url = 'https://saborbaiano.net.br/api/products';
  final http.Client client;
  RatingsController({
    required this.client,
  });
  Future<void> addRating(
    int userId,
    int productId,
    double stars,
    String comment,
  ) async {
    final addRatingUrl = Uri.parse(
      '$url/$productId/ratings',
    );
    final response = await client.post(
      addRatingUrl,
      headers: {
        'Content-Type': 'application/json',
      },
      body: json.encode(
        {
          'stars': stars,
          'comment': comment,
        },
      ),
    );
    if (response.statusCode == 201) {
      print(
        'Ratting added',
      );
    } else {
      print(
        response.statusCode,
      );
    }
  }

  Future<List<RatingModel>> getRatings(int productId) async {
    final getRatingsUrl = Uri.parse(
      '$url/$productId/ratings',
    );
    final response = await client.get(
      getRatingsUrl,
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(
        response.body,
      );
      return data
          .map(
            (
              json,
            ) => RatingModel.fromJson(
              json,
            ),
          )
          .toList();
    } else {
      throw Exception(
        'Failed to load',
      );
    }
  }
}
