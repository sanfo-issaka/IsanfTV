import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:media_kit/media_kit.dart' as mk;

import '../../../core/theme/app_colors.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/player_provider.dart';
import '../../services/player/player_service.dart' as ps;
import 'widgets/channel_overlay.dart';
import 'widgets/player_controls.dart';

final _videoControllerProvider = Provider<VideoController>((ref) {
  final playerService = ref.watch(playerServiceProvider);
  if (playerService is! MediaKitPlayerServiceAccessor) {
    throw Exception('Player service does not expose media_kit Player');
  }
  return VideoController(playerService.mkPlayer);
});

class PlayerScreen extends ConsumerStatefulWidget {
  const PlayerScreen({super.key});

  @override
  ConsumerState<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends ConsumerState<PlayerScreen> {
  bool _showControls = true;
  bool _showChannelOverlay = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    _startPlayback();
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    super.dispose();
  }

  void _startPlayback() {
    final channel = ref.read(currentChannelProvider);
    if (channel != null) {
      ref
          .read(playerServiceProvider)
          .open(channel.streamUrl, httpHeaders: channel.httpHeaders);
    }
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
      _showChannelOverlay = false;
    });

    if (_showControls) {
      Future.delayed(const Duration(seconds: 5), () {
        if (mounted && _showControls) {
          setState(() => _showControls = false);
        }
      });
    }
  }

  void _zapChannel(int direction) {
    final channels = ref.read(channelListForPlayerProvider);
    if (channels.isEmpty) return;

    var index = ref.read(currentChannelIndexProvider);
    index = (index + direction) % channels.length;
    if (index < 0) index = channels.length - 1;

    ref.read(currentChannelIndexProvider.notifier).state = index;
    ref.read(currentChannelProvider.notifier).state = channels[index];

    final channel = channels[index];
    ref
        .read(playerServiceProvider)
        .open(channel.streamUrl, httpHeaders: channel.httpHeaders);

    setState(() => _showChannelOverlay = true);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showChannelOverlay = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final channel = ref.watch(currentChannelProvider);
    final playerState = ref.watch(playerStateProvider);

    if (channel == null) {
      return const Scaffold(
        body: Center(child: Text('No channel selected')),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: KeyboardListener(
        focusNode: FocusNode()..requestFocus(),
        onKeyEvent: (event) {
          if (event is KeyDownEvent) {
            if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _zapChannel(-1);
            } else if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
              _zapChannel(1);
            } else if (event.logicalKey == LogicalKeyboardKey.select ||
                event.logicalKey == LogicalKeyboardKey.enter) {
              _toggleControls();
            } else if (event.logicalKey == LogicalKeyboardKey.escape ||
                event.logicalKey == LogicalKeyboardKey.goBack) {
              Navigator.of(context).pop();
            }
          }
        },
        child: GestureDetector(
          onTap: _toggleControls,
          onVerticalDragEnd: (details) {
            if (details.primaryVelocity != null) {
              if (details.primaryVelocity! < 0) {
                _zapChannel(1);
              } else {
                _zapChannel(-1);
              }
            }
          },
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Video
              Consumer(
                builder: (context, ref, _) {
                  try {
                    final controller = ref.watch(_videoControllerProvider);
                    return Video(controller: controller);
                  } catch (_) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }
                },
              ),

              // Buffering indicator
              playerState.when(
                data: (state) {
                  if (state == ps.PlayerState.buffering) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
                loading: () => const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
                error: (_, __) => const SizedBox.shrink(),
              ),

              // Channel overlay (on zap)
              if (_showChannelOverlay)
                ChannelOverlay(channel: channel),

              // Controls overlay
              if (_showControls)
                PlayerControls(
                  channel: channel,
                  onBack: () => Navigator.of(context).pop(),
                  onFavoriteToggle: () {
                    ref
                        .read(favoriteIdsProvider.notifier)
                        .toggle(channel.id);
                  },
                  isFavorite: ref
                      .watch(favoriteIdsProvider)
                      .contains(channel.id),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

mixin MediaKitPlayerServiceAccessor {
  mk.Player get mkPlayer;
}
