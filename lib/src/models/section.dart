import 'dart:convert';

import 'package:gyawun_shared/gyawun_shared.dart';

class Section {
  final String? title;
  final String? continuation;
  final List<SectionItem> items;
  final SectionType type;
  final int? itemsPerColumn;
  final SectionTrailing? trailing;
  final DataProvider provider;

  Section({
    required this.title,
    this.continuation,
    required this.items,
    required this.trailing,
    required this.provider,
    this.itemsPerColumn,
    this.type = SectionType.row,
  });

  Section copyWith({
    String? title,
    String? continuation,
    List<SectionItem>? items,
    SectionType? type,
    int? itemsPerColumn,
    SectionTrailing? trailing,
    DataProvider? provider,
  }) => Section(
    title: title ?? this.title,
    continuation: continuation ?? this.continuation,
    items: items ?? this.items,
    itemsPerColumn: itemsPerColumn ?? this.itemsPerColumn,
    trailing: trailing ?? this.trailing,
    provider: provider ?? this.provider,
  );

  Map<String, Object?> toMap() => {
    'title': title,
    'continuation': continuation,
    'items': items.map((item) => item.toJson()).toList(),
    'trailing': trailing,
    'provider': provider,
    'itemsPerColumn': itemsPerColumn,
    'type': type,
  };
  String toJson() => jsonEncode(toMap());
}

class SectionTrailing {
  final String text;
  final Map<String, dynamic>? endpoint;
  final bool isPlayable;

  SectionTrailing({
    required this.text,
    required this.endpoint,
    required this.isPlayable,
  });
}
