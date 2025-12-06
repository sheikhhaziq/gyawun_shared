// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'section_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SectionItem _$SectionItemFromJson(Map<String, dynamic> json) => SectionItem(
  id: json['id'] as String,
  title: json['title'] as String,
  subtitle: json['subtitle'] as String?,
  thumbnails: (json['thumbnails'] as List<dynamic>)
      .map((e) => Thumbnail.fromJson(e as Map<String, dynamic>))
      .toList(),
  endpoint: json['endpoint'] as Map<String, dynamic>?,
  radioEndpoint: json['radioEndpoint'] as Map<String, dynamic>?,
  shuffleEndpoint: json['shuffleEndpoint'] as Map<String, dynamic>?,
  artists:
      (json['artists'] as List<dynamic>?)
          ?.map((e) => Artist.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  isExplicit: json['isExplicit'] as bool? ?? false,
  provider: $enumDecode(_$DataProviderEnumMap, json['provider']),
  type: $enumDecode(_$SectionItemTypeEnumMap, json['type']),
);

Map<String, dynamic> _$SectionItemToJson(SectionItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'thumbnails': instance.thumbnails
          .map((thumbnail) => thumbnail.toJson())
          .toList(),
      'artists': instance.artists.map((artist) => artist.toJson()).toList(),
      'endpoint': instance.endpoint,
      'radioEndpoint': instance.radioEndpoint,
      'shuffleEndpoint': instance.shuffleEndpoint,
      'isExplicit': instance.isExplicit,
      'provider': _$DataProviderEnumMap[instance.provider]!,
      'type': _$SectionItemTypeEnumMap[instance.type]!,
    };

const _$DataProviderEnumMap = {
  DataProvider.ytmusic: 'ytmusic',
  DataProvider.jiosavan: 'jiosavan',
};

const _$SectionItemTypeEnumMap = {
  SectionItemType.song: 'song',
  SectionItemType.video: 'video',
  SectionItemType.episode: 'episode',
  SectionItemType.album: 'album',
  SectionItemType.playlist: 'playlist',
  SectionItemType.artist: 'artist',
  SectionItemType.radioStation: 'radioStation',
  SectionItemType.podcast: 'podcast',
  SectionItemType.button: 'button',
  SectionItemType.unknown: 'unknown',
};
