 class Post {
  String author;
  String role;      
  String type;      
  String text;
  bool urgent;
  DateTime time;

  Post(
    this.author,
    this.role,
    this.type,
    this.text,
    this.urgent,
    this.time,
  );

  @override
  String toString() {
    return '$author ($role) - $type';
  }
}