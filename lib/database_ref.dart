// lib/database_ref.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';

// Global database reference with your custom URL
final DatabaseReference databaseRef = FirebaseDatabase.instanceFor(
        app: Firebase.app(),
        databaseURL:
            "https://travenor-9f2f5-default-rtdb.asia-southeast1.firebasedatabase.app")
    .ref();
