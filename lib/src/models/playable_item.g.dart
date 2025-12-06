// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playable_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlayableItem _$PlayableItemFromJson(Map<String, dynamic> json) => PlayableItem(
  id: json['id'] as String,
  title: json['title'] as String,
  subtitle: json['subtitle'] as String?,
  endpoint: json['endpoint'] as Map<String, dynamic>?,
  radioEndpoint: json['radioEndpoint'] as Map<String, dynamic>?,
  shuffleEndpoint: json['shuffleEndpoint'] as Map<String, dynamic>?,
  thumbnails: (json['thumbnails'] as List<dynamic>)
      .map((e) => Thumbnail.fromJson(e as Map<String, dynamic>))
      .toList(),
  artists:
      (json['artists'] as List<dynamic>?)
          ?.map((e) => Artist.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  isExplicit: json['isExplicit'] as bool? ?? false,
  provider: $enumDecode(_$DataProviderEnumMap, json['provider']),
  type: $enumDecode(_$SectionItemTypeEnumMap, json['type']),
  album: json['album'] == null
      ? null
      : Album.fromJson(json['album'] as Map<String, dynamic>),
  downloadItems: (json['downloadItems'] as List<dynamic>?)
      ?.map((e) => DownloadItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PlayableItemToJson(PlayableItem instance) =>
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
      'album': instance.album?.toJson(),
      'downloadItems': instance.downloadItems?.map((d) => d.toJson()).toList(),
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
