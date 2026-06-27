class Khassida {
  const Khassida({
    required this.id,
    required this.title,
    required this.author,
    this.pdfAsset,
    this.pdfUrl,
  });

  final String id;
  final String title;
  final String author;

  /// Chemin vers un PDF embarqué dans l'application (assets/...).
  final String? pdfAsset;

  /// URL d'un PDF hébergé sur Supabase Storage.
  final String? pdfUrl;

  factory Khassida.fromFirestore(String id, Map<String, dynamic> data) {
    return Khassida(
      id: id,
      title: data['title'] as String,
      author: data['author'] as String,
      pdfAsset: data['pdfAsset'] as String?,
      pdfUrl: data['pdfUrl'] as String?,
    );
  }
}
