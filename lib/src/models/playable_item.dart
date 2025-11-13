import 'package:gyawun_shared/gyawun_shared.dart';
import 'package:json_annotation/json_annotation.dart';

part 'playable_item.g.dart';

@JsonSerializable()
class PlayableItem extends SectionItem {
  final Album? album;
  final List<DownloadItem>? downloadItems;
  PlayableItem({
    required super.id,
    required super.title,
    required super.subtitle,
    required super.endpoint,
    required super.radioEndpoint,
    required super.shuffleEndpoint,
    required super.thumbnails,
    super.artists,
    super.isExplicit,
    required super.provider,
    required super.type,
    required this.album,
    required this.downloadItems,
  });

  factory PlayableItem.fromJson(Map<String, dynamic> json) =>
      _$PlayableItemFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PlayableItemToJson(this);
}
