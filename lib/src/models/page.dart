import 'dart:convert';

import 'package:gyawun_shared/gyawun_shared.dart';

class Page {
  final PageHeader? header;
  final List<ChipItem> chips;
  List<Section> sections;
  final DataProvider provider;
  String? continuation;

  Page({
    required this.sections,
    this.chips = const [],
    required this.header,
    required this.provider,
    this.continuation,
  });

  Map<String, dynamic> toMap() => {
    'header': header?.toMap(),
    'chips': chips,
    "sections": sections.map((section) => section.toMap()).toList(),
    'continuation': continuation,
    'provider': provider,
  };
  String toJson() => jsonEncode(toMap());
}

class PageHeader {
  final String id;
  final String title;
  final String subtitle;
  final String? description;

  final List<Thumbnail> thumbnails;
  final Map<String, dynamic>? playEndpoint;
  final Map<String, dynamic>? radioEndpoint;
  final Map<String, dynamic>? shuffleEndpoint;
  List<Module> modules;

  PageHeader({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.thumbnails,
    required this.playEndpoint,
    required this.radioEndpoint,
    required this.shuffleEndpoint,
    required this.modules,
  });

  Map<String, dynamic> toMap() => {
    "id": id,
    "title": title,
    "subtitle": subtitle,
    "description": description,
    "thumbnails": thumbnails.map((thumbnail) => thumbnail.toJson()).toList(),
    "playEndpoint": playEndpoint,
    "radioEndpoint": radioEndpoint,
    "shuffleEndpoint": shuffleEndpoint,
    "modules": modules.map((module) => module.toMap()).toList(),
  };
  String toJson() => jsonEncode(toMap());
}

class Module {
  String source;
  String title;
  Map<String, dynamic>? params;

  Module({required this.title, required this.source, required this.params});

  Map<String, Object?> toMap() => {
    "source": source,
    "title": title,
    "params": params,
  };
  String toJson() => jsonEncode(toMap());
}
