import '../entities/channel.dart';
import '../entities/channel_group.dart';

abstract class ChannelRepository {
  List<Channel> getAll();
  List<Channel> getByPlaylistId(String playlistId);
  List<Channel> getByGroup(String group);
  Channel? getById(String id);
  List<ChannelGroup> getGroups();
  List<Channel> search(String query);
}
