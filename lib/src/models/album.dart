import 'package:json_annotation/json_annotation.dart';

part 'album.g.dart';

@JsonSerializable()
class Album {
  final String id;
  final String name;
  final Map<String, dynamic>? endpoint;
  Album({required this.id, required this.name, required this.endpoint});

  factory Album.fromJson(Map<String, dynamic> json) => _$AlbumFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumToJson(this);

  // Map<String, Object?> toMap() => {
  //   "id": id,
  //   "name": name,
  //   "endpoint": endpoint,
  // };
  // String toJson() => jsonEncode(toMap());
}
