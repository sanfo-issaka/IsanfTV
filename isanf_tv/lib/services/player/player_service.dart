enum PlayerState { idle, buffering, playing, paused, error }

abstract class PlayerService {
  Future<void> open(String url, {Map<String, String>? httpHeaders});
  Future<void> play();
  Future<void> pause();
  Future<void> stop();
  Future<void> seekTo(Duration position);
  Stream<PlayerState> get stateStream;
  Stream<Duration> get positionStream;
  Stream<Duration> get durationStream;
  Duration get currentPosition;
  Duration get currentDuration;
  PlayerState get currentState;
  Future<void> dispose();
}
