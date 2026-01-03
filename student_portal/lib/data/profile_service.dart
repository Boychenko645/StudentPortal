import 'package:cloud_firestore/cloud_firestore.dart';
import 'student_profile.dart';

class ProfileService {
  Future<StudentProfile> getStudentData() async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('students')
          .get();

      if (snapshot.docs.isNotEmpty) {
        var doc = snapshot.docs.first;
        return StudentProfile.fromJson(doc.data() as Map<String, dynamic>);
      } else {
        throw Exception("У базі порожньо!");
      }
    } catch (e) {
      print("Помилка Firebase: $e");
      return StudentProfile(
        name: "Помилка",
        group: "Error",
        specialty: "-",
        email: "-",
        studentId: "-",
        description: "$e",
        photoUrl: "assets/photo.jpg",
      );
    }
  }
}
