## 0.2.1

* Updated minimum SDK to Flutter `>=3.50.0` and Dart `^3.14.0`.
* Updated dependencies to their latest compatible versions (no API changes).
* Updated `cupertino_icons` to `^2.0.0` in example.
* Migrated example from the deprecated `package:flutter/material.dart` to `material_ui`.
* Example now depends on the local `geo_sort` package via `path`.
* Updated example Android tooling to Gradle 9.5.0, Android Gradle Plugin 9.3.1, Kotlin 2.4.20 and Java 17.
* Example iOS and macOS projects now use Swift Package Manager; removed CocoaPods leftovers.
* Updated example minimum versions to iOS 15.0 and macOS 12.0.

* Fixed distances being rounded to whole kilometers, which returned nearby items in the wrong order and made fractional `maxDistance` values inaccurate.
* Fixed `GeoDistanceAlgorithm.haversine` (the default) actually using the Vincenty formula.

## 0.2.0

+ Added `latlong2` as dependency, replacing the internal Haversine implementation.
+ Added `GeoDistanceAlgorithm` enum to choose the distance formula per call.
+ Added support for **Vincenty** algorithm (accurate to ~0.5 mm on WGS-84 ellipsoid) via `GeoDistanceAlgorithm.vincenty`.
+ **Haversine** remains the default (`GeoDistanceAlgorithm.haversine`), powered by `latlong2`.

* Updated minimum Flutter version to `>=3.27.0`.
* Updated `flutter_lints` to `^6.0.0`.
* Updated `cupertino_icons` to `^1.0.8` in example.
* Updated README with algorithm selection docs and parameter table.

- Removed internal `utils.dart` and custom Haversine formula (replaced by `latlong2`).
- Removed `GeoSort.getDoublePropertyValue` — `sortByLatLong` now accesses `HasLocation` properties directly.

* Fixed deprecated `ThemeData.primarySwatch` in example (now uses `ColorScheme.fromSeed`).
* Fixed potential `FormatException` crash in example when coordinate fields contain invalid input (`double.tryParse` with fallback).

## 0.1.0

+ Added support for sorting locations by distance from a reference location.
+ Added `GeoSort` utility class.
+ Added `sortByLatLong` method to `GeoSort` class.
+ Added `TestLocation` class implementing `HasLocation` interface for testing purposes.
+ Added tests for `GeoSort` class.

* Updated documentation to include instructions on how to use the `GeoSort` utility class.
* Updated documentation with explanations of parameters and usage examples.
* Updated `GeoSort.sortByLatLong` method to accept generic type that extends `HasLocation`.

* Fixed a bug in the calculation of distances in `GeoSort.sortByLatLong` method.

## 0.0.3

* Add Example files.

## 0.0.2

* First Release.

## 0.0.1

* TODO: Describe initial release.
