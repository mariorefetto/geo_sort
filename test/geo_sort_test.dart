import 'package:flutter_test/flutter_test.dart';
import 'package:geo_sort/geo_sort.dart';

void main() {
  group('GeoSort', () {
    test('sortByLatLong sorts items by distance in ascending order', () {
      final List<TestLocation> locations = [
        TestLocation(
          id: 1,
          city: 'Rome',
          latitude: 41.9028,
          longitude: 12.4964,
        ),
        TestLocation(
          id: 2,
          city: 'Milan',
          latitude: 45.4642,
          longitude: 9.1900,
        ),
        TestLocation(
          id: 3,
          city: 'Naples',
          latitude: 40.8518,
          longitude: 14.2681,
        ),
      ];

      final sortedLocations = GeoSort.sortByLatLong(
        items: locations,
        latitude: 41.9028,
        longitude: 12.4964,
      );

      expect(
        sortedLocations.map((loc) => loc.city),
        orderedEquals(['Rome', 'Naples', 'Milan']),
      );
    });

    test('sortByLatLong sorts items by distance in descending order', () {
      final List<TestLocation> locations = [
        TestLocation(
          id: 1,
          city: 'Rome',
          latitude: 41.9028,
          longitude: 12.4964,
        ),
        TestLocation(
          id: 2,
          city: 'Milan',
          latitude: 45.4642,
          longitude: 9.1900,
        ),
        TestLocation(
          id: 3,
          city: 'Naples',
          latitude: 40.8518,
          longitude: 14.2681,
        ),
      ];

      final sortedLocations = GeoSort.sortByLatLong(
        items: locations,
        latitude: 41.9028,
        longitude: 12.4964,
        ascending: false,
      );

      expect(
        sortedLocations.map((loc) => loc.city),
        orderedEquals(['Milan', 'Naples', 'Rome']),
      );
    });

    for (final algorithm in GeoDistanceAlgorithm.values) {
      group('with ${algorithm.name}', () {
        // Points north of the reference, 0.001 degrees being about 111 m.
        final nearby = [
          TestLocation(id: 1, city: '300m', latitude: 41.9055, longitude: 12.5),
          TestLocation(id: 2, city: '200m', latitude: 41.9046, longitude: 12.5),
          TestLocation(id: 3, city: '10m', latitude: 41.9029, longitude: 12.5),
        ];

        List<String> sortNearby({bool ascending = true, double? maxDistance}) {
          return GeoSort.sortByLatLong(
            items: nearby,
            latitude: 41.9028,
            longitude: 12.5,
            ascending: ascending,
            maxDistance: maxDistance,
            algorithm: algorithm,
          ).map((loc) => loc.city).toList();
        }

        test('sorts items less than 1 km apart', () {
          expect(sortNearby(), ['10m', '200m', '300m']);
          expect(sortNearby(ascending: false), ['300m', '200m', '10m']);
        });

        test('applies a fractional maxDistance', () {
          expect(sortNearby(maxDistance: 0.1), ['10m']);
          expect(sortNearby(maxDistance: 0.25), ['10m', '200m']);
        });
      });
    }

    test('haversine and vincenty use different formulas', () {
      // Rome-Milan is about 477.42 km with haversine and 477.03 km with
      // vincenty, so a limit between the two tells them apart.
      final milan = [
        TestLocation(id: 1, city: 'Milan', latitude: 45.4642, longitude: 9.19),
      ];

      List<TestLocation> within(GeoDistanceAlgorithm algorithm) {
        return GeoSort.sortByLatLong(
          items: milan,
          latitude: 41.9028,
          longitude: 12.4964,
          maxDistance: 477.2,
          algorithm: algorithm,
        );
      }

      expect(within(GeoDistanceAlgorithm.haversine), isEmpty);
      expect(within(GeoDistanceAlgorithm.vincenty), hasLength(1));
    });
  });
}

class TestLocation implements HasLocation {
  TestLocation({
    required this.id,
    required this.city,
    required this.latitude,
    required this.longitude,
  });
  final int id;
  final String city;
  @override
  final double latitude;
  @override
  final double longitude;

  double? getLatitude() => latitude;
  double? getLongitude() => longitude;
}
