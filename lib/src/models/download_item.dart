import 'package:json_annotation/json_annotation.dart';

part 'download_item.g.dart';

@JsonSerializable()
class DownloadItem {
  int quality;
  String url;
  DownloadItem({required this.quality, required this.url});

  factory DownloadItem.fromJson(Map<String, dynamic> json) =>
      _$DownloadItemFromJson(json);

  Map<String, dynamic> toJson() => _$DownloadItemToJson(this);

  // Map<String, Object> toMap() => {"quality": quality, "url": url};
  // String toJson() => jsonEncode(toMap());
}
