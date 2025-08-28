import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Profil {
  static Future<Map<String, dynamic>?> lihatProfil() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;

    final doc = await FirebaseFirestore.instance.collection('User_Tabel').doc(uid).get();
    if (doc.exists) {
      return doc.data();
    }
    return null;
  }
}
