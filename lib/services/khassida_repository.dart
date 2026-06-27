import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/khassida.dart';

class KhassidaRepository {
  final _collection = FirebaseFirestore.instance.collection('khassidas');

  Future<List<Khassida>> loadAll() async {
    final snapshot = await _collection.orderBy('title').get();
    return snapshot.docs
        .map((doc) => Khassida.fromFirestore(doc.id, doc.data()))
        .toList();
  }
}
