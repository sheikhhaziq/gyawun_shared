import 'package:gyawun_shared/gyawun_shared.dart';
import 'package:json_annotation/json_annotation.dart';

part 'section_item.g.dart';

@JsonSerializable()
class SectionItem {
  String id;
  String title;
  String? subtitle;
  List<Thumbnail> thumbnails;

  final List<Artist> artists;
  Map<String, dynamic>? endpoint;
  Map<String, dynamic>? radioEndpoint;
  Map<String, dynamic>? shuffleEndpoint;
  bool isExplicit;
  final DataProvider provider;
  SectionItemType type;
  SectionItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.thumbnails,
    required this.endpoint,
    required this.radioEndpoint,
    required this.shuffleEndpoint,
    this.artists = const [],
    this.isExplicit = false,
    required this.provider,
    required this.type,
  });

  factory SectionItem.fromJson(Map<String, dynamic> json) =>
      _$SectionItemFromJson(json);

  Map<String, dynamic> toJson() => _$SectionItemToJson(this);
}
