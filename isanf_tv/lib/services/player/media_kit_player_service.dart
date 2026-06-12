import 'dart:async';

import 'package:media_kit/media_kit.dart' as mk;

import '../../presentation/screens/player/player_screen.dart';
import 'player_service.dart';

class MediaKitPlayerService
    with MediaKitPlayerServiceAccessor
    implements PlayerService {
  late final mk.Player _player;
  final _stateController = StreamController<PlayerState>.broadcast();
  PlayerState _currentState = PlayerState.idle;
  Duration _currentPosition = Duration.zero;
  Duration _currentDuration = Duration.zero;

  final List<StreamSubscription> _subscriptions = [];

  @override
  mk.Player get mkPlayer => _player;

  MediaKitPlayerService() {
    _player = mk.Player();
    _setupListeners();
  }

  void _setupListeners() {
    _subscriptions.add(
      _player.stream.playing.listen((playing) {
        if (playing) {
          _updateState(PlayerState.playing);
        } else if (_currentState == PlayerState.playing) {
          _updateState(PlayerState.paused);
        }
      }),
    );

    _subscriptions.add(
      _player.stream.buffering.listen((buffering) {
        if (buffering) {
          _updateState(PlayerState.buffering);
        } else if (_currentState == PlayerState.buffering) {
          _updateState(PlayerState.playing);
        }
      }),
    );

    _subscriptions.add(
      _player.stream.position.listen((position) {
        _currentPosition = position;
      }),
    );

    _subscriptions.add(
      _player.stream.duration.listen((duration) {
        _currentDuration = duration;
      }),
    );

    _subscriptions.add(
      _player.stream.error.listen((error) {
        if (error.isNotEmpty) {
          _updateState(PlayerState.error);
        }
      }),
    );
  }

  void _updateState(PlayerState state) {
    _currentState = state;
    _stateController.add(state);
  }

  @override
  Future<void> open(String url, {Map<String, String>? httpHeaders}) async {
    _updateState(PlayerState.buffering);
    await _player.open(
      mk.Media(url, httpHeaders: httpHeaders),
      play: true,
    );
  }

  @override
  Future<void> play() async => _player.play();

  @override
  Future<void> pause() async => _player.pause();

  @override
  Future<void> stop() async {
    await _player.stop();
    _updateState(PlayerState.idle);
  }

  @override
  Future<void> seekTo(Duration position) async {
    await _player.seek(position);
  }

  @override
  Stream<PlayerState> get stateStream => _stateController.stream;

  @override
  Stream<Duration> get positionStream => _player.stream.position;

  @override
  Stream<Duration> get durationStream => _player.stream.duration;

  @override
  Duration get currentPosition => _currentPosition;

  @override
  Duration get currentDuration => _currentDuration;

  @override
  PlayerState get currentState => _currentState;

  @override
  Future<void> dispose() async {
    for (final sub in _subscriptions) {
      await sub.cancel();
    }
    await _stateController.close();
    await _player.dispose();
  }
}
