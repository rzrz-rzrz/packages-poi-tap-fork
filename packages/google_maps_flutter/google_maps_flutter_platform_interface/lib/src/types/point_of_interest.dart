// Copyright 2013 The Flutter Authors
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/foundation.dart' show immutable;

import 'types.dart';

/// A point of interest (POI) on the map, such as a park, school, or business.
///
/// This object is returned when a user taps on a POI on the map.
@immutable
class PointOfInterest {
  /// Creates an immutable representation of a point of interest.
  const PointOfInterest({
    required this.position,
    required this.placeId,
    required this.name,
  });

  /// The geographical location of the POI.
  final LatLng position;

  /// The unique Place ID defined by Google (e.g., "ChIJj61dQgK6j4AR4GeTYWZsKWw").
  final String placeId;

  /// Human-readable name of the POI as exposed by the native Google Maps SDK
  /// (e.g. "Discovery Park"). Always non-null when supplied by the platform;
  /// callers receiving older pigeon payloads without a name should pass an
  /// empty string for backward-compatibility.
  final String name;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is PointOfInterest &&
        position == other.position &&
        placeId == other.placeId &&
        name == other.name;
  }

  @override
  int get hashCode => Object.hash(position, placeId, name);

  @override
  String toString() {
    return 'PointOfInterest{position: $position, placeId: $placeId, name: $name}';
  }
}
