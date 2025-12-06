class ChipItem {
  String title;
  Map endpoint;
  ChipType type;

  ChipItem({required this.title, required this.endpoint, required this.type});
}

enum ChipType { browse, search }
