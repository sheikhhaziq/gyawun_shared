# Gyawun Shared

A comprehensive Dart package providing shared models and data structures for music streaming services. This package serves as the foundation for both the [YTMusic](https://github.com/sheikhhaziq/ytmusic) and [JioSaavn](https://github.com/sheikhhaziq/jio_saavan) packages, offering a unified interface for working with music data across different providers.

## Features

- 🎵 **Unified Models** - Consistent data structures across multiple music providers
- 🔄 **Provider Abstraction** - Support for multiple music services (YouTube Music, JioSaavn, etc.)
- 📊 **Rich Metadata** - Comprehensive models for songs, albums, artists, playlists, and podcasts
- 🎨 **Flexible Layouts** - Support for various UI section types (rows, grids, lists)
- 🔗 **Navigation** - Endpoint models for seamless navigation between content
- 📱 **JSON Serialization** - Built-in support for JSON encoding/decoding
- 🎯 **Type Safety** - Strongly typed models with enums for better code quality

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  gyawun_shared:
    git:
      url: https://github.com/sheikhhaziq/gyawun_shared.git
```

Then run:

```bash
dart pub get
```

## Core Models

### Page

The `Page` model represents a complete content page with header, sections, and navigation chips.

```dart
final page = Page(
  header: PageHeader(
    id: "page_id",
    title: "My Playlist",
    subtitle: "50 songs",
    description: "A great collection of music",
    thumbnails: [thumbnail1, thumbnail2],
    playEndpoint: {"browseId": "play_id"},
    radioEndpoint: {"browseId": "radio_id"},
    shuffleEndpoint: {"browseId": "shuffle_id"},
    modules: [module1, module2],
  ),
  chips: [chip1, chip2],
  sections: [section1, section2],
  continuation: "continuation_token",
  provider: DataProvider.ytmusic,
);

// Serialize to JSON
final json = page.toJson();
final map = page.toMap();
```

### PageHeader

Contains metadata and actions for a page (album, playlist, artist, etc.).

```dart
final header = PageHeader(
  id: "album_id",
  title: "Album Title",
  subtitle: "Artist Name • 2024",
  description: "Album description here",
  thumbnails: [
    Thumbnail(url: "image_url", width: 500, height: 500),
  ],
  playEndpoint: {"videoId": "video_id"},
  radioEndpoint: {"playlistId": "radio_id"},
  shuffleEndpoint: {"playlistId": "shuffle_id"},
  modules: [
    Module(
      title: "More Info",
      source: "additional_data",
      params: {"key": "value"},
    ),
  ],
);
```

### Section

Represents a group of related items with optional continuation for pagination.

```dart
final section = Section(
  title: "Recommended for You",
  continuation: "continuation_token",
  items: [item1, item2, item3],
  type: SectionType.row,
  itemsPerColumn: 2,
  trailing: SectionTrailing(
    text: "Show all",
    endpoint: {"browseId": "browse_more"},
    isPlayable: false,
  ),
  provider: DataProvider.youtube,
);

// Copy with modifications
final updatedSection = section.copyWith(
  items: [...section.items, newItem],
);

// Serialize
final json = section.toJson();
final map = section.toMap();
```

### SectionItem

The core model representing individual content items (songs, albums, artists, playlists).

```dart
final song = SectionItem(
  id: "song_id",
  title: "Song Title",
  subtitle: "Artist Name • Album Name",
  thumbnails: [
    Thumbnail(url: "thumbnail_url", width: 120, height: 120),
  ],
  artists: [
    Artist(id: "artist_id", name: "Artist Name"),
  ],
  endpoint: {"videoId": "video_id"},
  radioEndpoint: {"videoId": "video_id"},
  shuffleEndpoint: null,
  isExplicit: true,
  type: SectionItemType.song,
  provider: DataProvider.youtube,
);

// JSON serialization (uses json_annotation)
final json = song.toJson();
final fromJson = SectionItem.fromJson(jsonData);
```

## Enums

### DataProvider

Identifies the source of the data:

```dart
enum DataProvider {
  ytmusic,
  jiosavan,
  // Add more providers as needed
}
```

### SectionType

Defines the layout type for sections:

```dart
enum SectionType {
  singleColumn,   // Single column layout
  row,            // Horizontal scrolling row
  grid,           // Grid layout
  multiColumnRow, // Multiple columns in a row
  multiColumn,    // Multiple column layout
}
```

### SectionItemType

Categorizes different types of content:

```dart
enum SectionItemType {
  song,
  video,
  episode,
  album,
  playlist,
  artist,
  radioStation,
  podcast,
  button,
  unknown,
}
```

## Supporting Models

### PlayableItem

An extended `SectionItem` with album information and download links:

```dart
final playableSong = PlayableItem(
  id: "song_id",
  title: "Song Title",
  subtitle: "Artist Name • Album Name",
  thumbnails: [thumbnail],
  artists: [artist],
  endpoint: {"videoId": "video_id"},
  radioEndpoint: {"videoId": "video_id"},
  shuffleEndpoint: null,
  isExplicit: true,
  type: SectionItemType.song,
  provider: DataProvider.ytmusic,
  album: Album(
    id: "album_id",
    name: "Album Name",
  ),
  downloadItems: [
    DownloadItem(quality: 320, url: "https://example.com/320kbps.mp3"),
    DownloadItem(quality: 128, url: "https://example.com/128kbps.mp3"),
  ],
);

// JSON serialization
final json = playableSong.toJson();
final fromJson = PlayableItem.fromJson(jsonData);
```

### DownloadItem

Represents a downloadable audio file with quality information:

```dart
final downloadItem = DownloadItem(
  quality: 320, // bitrate in kbps
  url: "https://example.com/audio.mp3",
);

// JSON serialization
final json = downloadItem.toJson();
final fromJson = DownloadItem.fromJson(jsonData);
```

### Album

Album metadata (used within PlayableItem):

```dart
final album = Album(
  id: "album_id",
  name: "Album Name",
);
```

### Module

Additional data modules attached to page headers:

```dart
final module = Module(
  title: "About",
  source: "artist_bio",
  params: {
    "artistId": "artist_id",
    "includeDiscography": true,
  },
);
```

### SectionTrailing

Defines trailing actions for sections (e.g., "Show all" button):

```dart
final trailing = SectionTrailing(
  text: "Show all",
  endpoint: {"browseId": "show_all_id"},
  isPlayable: false,
);
```

### ChipItem

Navigation chips for filtering or switching views:

```dart
final chip = ChipItem(
  title: "Songs",
  endpoint: {"browseId": "songs_view"},
);
```

### Thumbnail

Image representations with dimensions:

```dart
final thumbnail = Thumbnail(
  url: "https://example.com/image.jpg",
  width: 640,
  height: 640,
);
```

### Artist

Artist metadata with optional navigation endpoint:

```dart
final artist = Artist(
  id: "artist_id",
  name: "Artist Name",
  endpoint: {"browseId": "artist_browse_id"},
);

// JSON serialization
final json = artist.toJson();
final fromJson = Artist.fromJson(jsonData);
```

## Usage Examples

### Building a Music Library Page

```dart
// Create a playlist page
final playlistPage = Page(
  header: PageHeader(
    id: "playlist_123",
    title: "Chill Vibes",
    subtitle: "30 songs • 2 hours",
    description: "Perfect music for relaxing",
    thumbnails: [playlistThumbnail],
    playEndpoint: {"playlistId": "playlist_123"},
    radioEndpoint: {"playlistId": "playlist_123_radio"},
    shuffleEndpoint: {"playlistId": "playlist_123"},
    modules: [],
  ),
  chips: [],
  sections: [
    Section(
      title: "Songs",
      items: songs,
      type: SectionType.singleColumn,
      trailing: null,
      provider: DataProvider.ytmusic,
    ),
    Section(
      title: "Similar Playlists",
      items: similarPlaylists,
      type: SectionType.row,
      trailing: SectionTrailing(
        text: "Show all",
        endpoint: {"browseId": "similar"},
        isPlayable: false,
      ),
      provider: DataProvider.ytmusic,
    ),
  ],
  provider: DataProvider.ytmusic,
);
```

### Working with Multiple Providers

```dart
// YouTube Music song
final ytSong = SectionItem(
  id: "yt_song_id",
  title: "Song Title",
  subtitle: "Artist Name",
  thumbnails: [ytThumbnail],
  artists: [ytArtist],
  endpoint: {"videoId": "video_id"},
  type: SectionItemType.song,
  provider: DataProvider.ytmusic,
);

// JioSaavn song
final jsSong = SectionItem(
  id: "js_song_id",
  title: "Song Title",
  subtitle: "Artist Name",
  thumbnails: [jsThumbnail],
  artists: [jsArtist],
  endpoint: {"songId": "song_id"},
  type: SectionItemType.song,
  provider: DataProvider.jiosavan,
);

// Mix them in a single section
final mixedSection = Section(
  title: "All Songs",
  items: [ytSong, jsSong],
  type: SectionType.singleColumn,
  trailing: null,
  provider: DataProvider.ytmusic, // Primary provider
);
```

### Pagination with Continuations

```dart
// Initial page load
Page page = await fetchHomePage();

// Load more sections
while (page.continuation != null) {
  final moreSections = await fetchContinuation(page.continuation!);
  page.sections.addAll(moreSections.sections);
  page.continuation = moreSections.continuation;
}
```

### Section Types in UI

```dart
Widget buildSection(Section section) {
  switch (section.type) {
    case SectionType.row:
      return HorizontalList(items: section.items);
    case SectionType.grid:
      return GridView(
        items: section.items,
        crossAxisCount: section.itemsPerColumn ?? 2,
      );
    case SectionType.singleColumn:
      return ListView(items: section.items);
    case SectionType.multiColumnRow:
      return MultiColumnRow(
        items: section.items,
        columns: section.itemsPerColumn ?? 3,
      );
    case SectionType.multiColumn:
      return MultiColumnLayout(items: section.items);
  }
}
```

## JSON Serialization

Models support both manual and automatic JSON serialization:

```dart
// Manual serialization (Page, Section)
final pageJson = page.toJson();
final pageMap = page.toMap();

// json_annotation serialization (SectionItem)
final itemJson = sectionItem.toJson();
final item = SectionItem.fromJson(jsonData);
```

## Type Safety

Use enums for better type safety:

```dart
// Instead of magic strings
if (item.type == SectionItemType.song) {
  playSong(item);
} else if (item.type == SectionItemType.album) {
  openAlbum(item);
}

// Provider-specific logic
switch (item.provider) {
  case DataProvider.ytmusic:
    return fetchYouTubeStream(item.id);
  case DataProvider.jiosavan:
    return fetchJioSaavnStream(item.id);
}

// Working with PlayableItem for downloads
if (item is PlayableItem && item.downloadItems != null) {
  final highQuality = item.downloadItems!
      .firstWhere((dl) => dl.quality == 320);
  downloadAudio(highQuality.url);
}
```

## Integration

This package is used by:

- **[YTMusic](https://github.com/sheikhhaziq/ytmusic)** - YouTube Music API wrapper
- **[JioSaavn](https://github.com/sheikhhaziq/jio_saavan)** - JioSaavn API wrapper
- **Gyawun App** - Multi-provider music streaming application

## Dependencies

- `json_annotation` - For JSON serialization support

## Contributing

Contributions are welcome! This is a foundational package, so please ensure:
- Models remain provider-agnostic
- Changes are backward compatible
- New fields are nullable or have default values
- Documentation is updated

## License

This package is part of the Gyawun project.

## Credits

Developed by [Sheikh Haziq](https://github.com/sheikhhaziq) for the Gyawun music streaming ecosystem.

## Support

For issues, questions, or contributions, please visit the [GitHub repository](https://github.com/sheikhhaziq/gyawun_shared).