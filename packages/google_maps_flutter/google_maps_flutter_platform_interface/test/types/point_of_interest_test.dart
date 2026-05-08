// Copyright 2013 The Flutter Authors
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';

void main() {
  group('PointOfInterest', () {
    test('constructor with all named parameters', () {
      const poi = PointOfInterest(
        position: LatLng(10.0, 20.0),
        placeId: 'test_id',
        name: 'Test POI',
      );
      expect(poi.position, const LatLng(10.0, 20.0));
      expect(poi.placeId, 'test_id');
      expect(poi.name, 'Test POI');
    });

    test('equality', () {
      const poi1 = PointOfInterest(
        position: LatLng(10.0, 20.0),
        placeId: 'ID',
        name: 'Name',
      );
      const poi2 = PointOfInterest(
        position: LatLng(10.0, 20.0),
        placeId: 'ID',
        name: 'Name',
      );
      const poi3 = PointOfInterest(
        position: LatLng(10.1, 20.0),
        placeId: 'ID',
        name: 'Name',
      );
      const poi4 = PointOfInterest(
        position: LatLng(10.0, 20.0),
        placeId: 'ID',
        name: 'Different Name',
      );

      expect(poi1, poi2);
      expect(poi1, isNot(poi3));
      expect(poi1, isNot(poi4));
    });

    test('hashCode', () {
      const poi1 = PointOfInterest(
        position: LatLng(10.0, 20.0),
        placeId: 'ID',
        name: 'Name',
      );
      const poi2 = PointOfInterest(
        position: LatLng(10.0, 20.0),
        placeId: 'ID',
        name: 'Name',
      );

      expect(poi1.hashCode, poi2.hashCode);
    });
  });
}
