import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/clothing_product.dart';

/// Regroupe les operations Firestore sur les vetements.
class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // La requete ne renvoie que les vetements du compte connecte.
  Stream<List<ClothingProduct>> watchProducts(String ownerId) {
    return _firestore
        .collection('products')
        .where('ownerId', isEqualTo: ownerId)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((document) => ClothingProduct.fromMap(document.data()))
              .toList(),
        );
  }

  // On conserve les memes champs Firestore qu'avant le deplacement.
  Future<void> addProduct(
    ClothingProduct product, {
    required String ownerId,
  }) async {
    await _firestore.collection('products').add({
      ...product.toMap(),
      'ownerId': ownerId,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
