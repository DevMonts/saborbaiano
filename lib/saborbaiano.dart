import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:saborbaiano/controller/ratings_controller.dart';
import 'package:saborbaiano/mock_http_client.dart';

void main() async {
  final mockClient = MockHttpClient();
  final ratingsController = RatingsController(
    client: mockClient,
  );
  when(
    mockClient.post(
      Uri.parse(
        'https://saborbaiano.net.br/api/products/1/ratings',
      ),
      headers: anyNamed(
        'headers',
      ),
      body: anyNamed(
        'body',
      ),
    ),
  ).thenAnswer(
    (_) async => http.Response(
      '{"message": "Rating added"}',
      201,
    ),
  );
  when(
    mockClient.get(
      Uri.parse(
        'https://saborbaiano.net.br/api/products/1/ratings',
      ),
    ),
  ).thenAnswer(
    (_) async => http.Response(
      '[{"id": "1", "userId": "1", "productId": "1", "rating": 5, "comment": "Top", "createdAt": "2023-09-30T12:00:00Z"}]',
      200,
    ),
  );
  await ratingsController.addRating(
    1,
    1,
    5,
    'Top',
  );
  final ratings = await ratingsController.getRatings(
    1,
  );
  print(
    ratings,
  );
}
