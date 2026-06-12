import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../providers/channel_provider.dart';
import '../../providers/epg_provider.dart';
import 'widgets/epg_program_card.dart';
import 'widgets/epg_timeline.dart';

class EpgScreen extends ConsumerStatefulWidget {
  const EpgScreen({super.key});

  @override
  ConsumerState<EpgScreen> createState() => _EpgScreenState();
}

class _EpgScreenState extends ConsumerState<EpgScreen> {
  String? _selectedChannelEpgId;

  @override
  Widget build(BuildContext context) {
    final channels = ref.watch(allChannelsProvider);
    final channelsWithEpg =
        channels.where((ch) => ch.epgId != null && ch.epgId!.isNotEmpty).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('TV Guide'),
      ),
      body: channelsWithEpg.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.calendar_month, size: 64, color: AppColors.textTertiary),
                  SizedBox(height: 16),
                  Text(
                    'No EPG data available',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add an EPG URL to your playlist to see the TV guide',
                    style: TextStyle(color: AppColors.textTertiary),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : Row(
              children: [
                SizedBox(
                  width: 200,
                  child: ListView.builder(
                    itemCount: channelsWithEpg.length,
                    itemBuilder: (context, index) {
                      final channel = channelsWithEpg[index];
                      final isSelected =
                          _selectedChannelEpgId == channel.epgId;
                      return ListTile(
                        selected: isSelected,
                        selectedTileColor: AppColors.primary.withOpacity(0.15),
                        title: Text(
                          channel.name,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () {
                          setState(() {
                            _selectedChannelEpgId = channel.epgId;
                          });
                        },
                      );
                    },
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: _selectedChannelEpgId != null
                      ? _EpgProgramList(
                          channelEpgId: _selectedChannelEpgId!)
                      : const Center(
                          child: Text(
                            'Select a channel to view its guide',
                            style:
                                TextStyle(color: AppColors.textTertiary),
                          ),
                        ),
                ),
              ],
            ),
    );
  }
}

class _EpgProgramList extends ConsumerWidget {
  final String channelEpgId;

  const _EpgProgramList({required this.channelEpgId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final programs = ref.watch(epgByChannelProvider(channelEpgId));

    if (programs.isEmpty) {
      return const Center(
        child: Text(
          'No programs available',
          style: TextStyle(color: AppColors.textTertiary),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: programs.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        return EpgProgramCard(program: programs[index]);
      },
    );
  }
}
