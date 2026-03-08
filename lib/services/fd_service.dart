import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/fd_model.dart';

class FDService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> addFD(String userId, FDModel fd) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('fds')
        .add(fd.toMap());
  }

  Future<List<FDModel>> getFDs(String userId) async {
    var snapshot =
        await _db.collection('users').doc(userId).collection('fds').get();

    return snapshot.docs
        .map((doc) => FDModel.fromMap(doc.id, doc.data()))
        .toList();
  }
}