import 'package:json_annotation/json_annotation.dart';

part 'thumbnail.g.dart';

@JsonSerializable()
class Thumbnail {
  int width;
  int height;
  String url;
  Thumbnail({required this.width, required this.height, required this.url});

  factory Thumbnail.fromJson(Map<String, dynamic> json) =>
      _$ThumbnailFromJson(json);

  Map<String, dynamic> toJson() => _$ThumbnailToJson(this);

  // Map<String, dynamic> toMap() => {
  //   "width": width,
  //   "height": height,
  //   "url": url,
  // };

  // String toJson() => jsonEncode(toMap());
}
