import 'package:flutter/material.dart';
import '../components/my_info_card.dart';
import '../data/student_profile.dart';
import '../data/profile_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  StudentProfile? _studentProfile;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final service = ProfileService();
    final data = await service.getStudentData();
    if (mounted) {
      setState(() {
        _studentProfile = data;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Мій Профіль")),

      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.indigo, width: 3),
                    ),
                    child: CircleAvatar(
                      radius: 70,
                      backgroundImage:
                          _studentProfile!.photoUrl.startsWith('http')
                          ? NetworkImage(_studentProfile!.photoUrl)
                          : AssetImage(_studentProfile!.photoUrl)
                                as ImageProvider,
                    ),
                  ),
                  const SizedBox(height: 15),

                  Text(
                    _studentProfile!.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Група ${_studentProfile!.group}",
                    style: const TextStyle(fontSize: 18, color: Colors.grey),
                  ),

                  const SizedBox(height: 30),
                  MyInfoCard(
                    icon: Icons.school,
                    label: "Спеціальність",
                    value: _studentProfile!.specialty,
                  ),
                  MyInfoCard(
                    icon: Icons.email,
                    label: "Email",
                    value: _studentProfile!.email,
                  ),
                  MyInfoCard(
                    icon: Icons.badge,
                    label: "Студентський",
                    value: _studentProfile!.studentId,
                  ),

                  const SizedBox(height: 20),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      _studentProfile!.description,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
