import 'package:json_annotation/json_annotation.dart';

part 'artist.g.dart';

@JsonSerializable()
class Artist {
  final String id;
  final String name;
  final Map<String, dynamic>? endpoint;
  Artist({required this.id, required this.name, required this.endpoint});

  factory Artist.fromJson(Map<String, dynamic> json) => _$ArtistFromJson(json);

  Map<String, dynamic> toJson() => _$ArtistToJson(this);

  // Map<String, Object?> toMap() => {
  //   "id": id,
  //   "name": name,
  //   "endpoint": endpoint,
  // };
  // String toJson() => jsonEncode(toMap());
}
