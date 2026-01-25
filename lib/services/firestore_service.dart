import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  String get uid => FirebaseAuth.instance.currentUser!.uid;

  Stream<QuerySnapshot> upcomingClasses() {
    return _db
        .collection('students')
        .doc(uid)
        .collection('upcoming_classes')
        .snapshots();
  }

  Stream<QuerySnapshot> assignments() {
    return _db
        .collection('students')
        .doc(uid)
        .collection('assignments')
        .snapshots();
  }

  Stream<QuerySnapshot> announcements() {
    return _db
        .collection('students')
        .doc(uid)
        .collection('announcements')
        .snapshots();
  }
}
