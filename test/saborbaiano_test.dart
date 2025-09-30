import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:test/test.dart';
import 'package:mockito/mockito.dart';

import 'package:saborbaiano/controller/ratings_controller.dart';
import 'mocks.mocks.dart';

void main() {
  group(
    'RatingsController',
    () {
      late MockClient mockClient;
      late RatingsController ratingsController;

      setUp(() {
        mockClient = MockClient();
        ratingsController = RatingsController(
          client: mockClient,
        );
      });
      test(
        'success on add rating',
        () async {
          final uri = Uri.parse(
            'https://saborbaiano.net.br/api/products/1/ratings',
          );
          when(
            mockClient.post(
              uri,
              headers: anyNamed(
                'headers',
              ),
              body: anyNamed(
                'body',
              ),
            ),
          ).thenAnswer(
            (
              _,
            ) async => http.Response(
              '{"message": "Ratting added"}',
              201,
            ),
          );
          await ratingsController.addRating(
            1,
            1,
            5,
            'Top',
          );

          verify(
            mockClient.post(
              uri,
              headers: anyNamed(
                'headers',
              ),
              body: anyNamed(
                'body',
              ),
            ),
          ).called(
            1,
          );
        },
      );

      test(
        'success on get rating',
        () async {
          final uri = Uri.parse(
            'https://saborbaiano.net.br/api/products/1/ratings',
          );

          when(
            mockClient.get(
              uri,
            ),
          ).thenAnswer(
            (
              _,
            ) async => http.Response(
              jsonEncode(
                [
                  {
                    "id": "1",
                    "userId": "1",
                    "productId": "1",
                    "rating": 5.0,
                    "comment": "Top",
                    "createdAt": "2023-09-30T12:00:00Z",
                  },
                ],
              ),
              200,
            ),
          );

          final ratings = await ratingsController.getRatings(
            1,
          );

          expect(
            ratings,
            isNotEmpty,
          );
          expect(
            ratings.first.rating,
            5,
          );
        },
      );
    },
  );
}
