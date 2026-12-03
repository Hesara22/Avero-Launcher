import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

class NavigationInfo {
  final String? nextTurn;
  final String? distance;
  final String? eta;
  final String? road;
  final NavigationSource source;

  const NavigationInfo({
    this.nextTurn,
    this.distance,
    this.eta,
    this.road,
    this.source = NavigationSource.none,
  });

  bool get isActive => nextTurn != null && nextTurn!.isNotEmpty;

  static const empty = NavigationInfo();

  IconData get turnIcon {
    final turn = nextTurn?.toLowerCase() ?? '';
    if (turn.contains('left')) return Icons.turn_left;
    if (turn.contains('right')) return Icons.turn_right;
    if (turn.contains('u-turn')) return Icons.u_turn_left;
    if (turn.contains('straight') || turn.contains('continue')) return Icons.straight;
    if (turn.contains('roundabout')) return Icons.roundabout_left;
    if (turn.contains('exit')) return Icons.exit_to_app;
    if (turn.contains('arrive') || turn.contains('destination')) return Icons.flag;
    return Icons.navigation;
  }

  factory NavigationInfo.fromMap(Map<dynamic, dynamic> map) {
    return NavigationInfo(
      nextTurn: map['nextTurn'] as String?,
      distance: map['distance'] as String?,
      eta: map['eta'] as String?,
      road: map['road'] as String?,
      source: map['source'] == 'waze'
          ? NavigationSource.waze
          : map['source'] == 'google_maps'
              ? NavigationSource.googleMaps
              : NavigationSource.none,
    );
  }
}

enum NavigationSource { none, googleMaps, waze }

class NavigationService {
  static const _eventChannel = EventChannel('com.avero.avero/navigation_events');

  StreamSubscription? _subscription;
  final _navController = StreamController<NavigationInfo>.broadcast();

  Stream<NavigationInfo> get navigationStream => _navController.stream;

  void start() {
    _subscription = _eventChannel.receiveBroadcastStream().listen(
      (event) {
        if (event is Map) {
          _navController.add(NavigationInfo.fromMap(event));
        }
      },
      onError: (_) {
        _navController.add(NavigationInfo.empty);
      },
    );
  }

  void stop() {
    _subscription?.cancel();
    _subscription = null;
  }

  void dispose() {
    stop();
    _navController.close();
  }
}
