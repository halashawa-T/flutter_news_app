class GeneralNews {
  final String id;
  final String urlToImage;
  final String description;
  const GeneralNews({required this.id, required this.urlToImage, required this.description});


  factory GeneralNews.fromJson(Map<String, dynamic> json) {
    return GeneralNews(
      id: json["id"] ?? "No ID",
      description: json["description"] ?? "No description",
      urlToImage: json["urlToImage"] ?? " ",
    );
  }

}