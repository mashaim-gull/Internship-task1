import 'package:flutter/material.dart';

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({super.key});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  static const Color _primaryBlue = Color(0xFF1565C0);

  String _name = 'Mashaim Gul';
  String _university = 'Government College Women University Sialkot';
  String _department = 'Computer Science';
  String _semester = '8th Semester';
  String _email = 'abc1234@gmail.com';
  String _phone = '+92 xxxxxxxxx';
  String _about =
      'I am a passionate Flutter developer and UI/UX designer with a strong '
      'interest in building modern, responsive, and user-friendly mobile '
      'applications. I enjoy learning new technologies and solving real-world '
      'problems through software.';

  Future<void> _editProfile() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Edit Profile Clicked')),
    );

    final updatedProfile = await showDialog<_ProfileData>(
      context: context,
      builder: (dialogContext) => _EditProfileDialog(
        initialProfile: _ProfileData(
          name: _name,
          university: _university,
          department: _department,
          semester: _semester,
          email: _email,
          phone: _phone,
          about: _about,
        ),
      ),
    );

    if (updatedProfile == null || !mounted) {
      return;
    }

    setState(() {
      _name = updatedProfile.name;
      _university = updatedProfile.university;
      _department = updatedProfile.department;
      _semester = updatedProfile.semester;
      _email = updatedProfile.email;
      _phone = updatedProfile.phone;
      _about = updatedProfile.about;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final horizontalPadding = screenWidth >= 600 ? 32.0 : 20.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Student Profile',
          style: TextStyle(fontSize: 27, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1D2939),
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                24,
                horizontalPadding,
                32,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ProfileHeader(name: _name, university: _university),
                  const SizedBox(height: 20),
                  _ProfileDetailsCard(
                    department: _department,
                    semester: _semester,
                    email: _email,
                    phone: _phone,
                  ),
                  const SizedBox(height: 20),
                  _AboutCard(about: _about),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: _editProfile,
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('Edit Profile'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(55),
                      backgroundColor: _primaryBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.name, required this.university});

  final String name;
  final String university;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120F172A),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 120,
            height: 120,
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x260F172A),
                  blurRadius: 14,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: CircleAvatar(
              backgroundColor: Colors.transparent,
              child: ClipOval(
                child: Image.asset(
                  'lib/assets/images/profile.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const ColoredBox(
                    color: Color(0xFFE3F2FD),
                    child: Center(
                      child: Icon(
                        Icons.person_rounded,
                        size: 54,
                        color: Color(0xFF1565C0),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            name,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontSize: 32,
                  color: const Color(0xFF1D2939),
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            university,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF667085),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
          ),
        ],
      ),
    );
  }
}

class _ProfileDetailsCard extends StatelessWidget {
  const _ProfileDetailsCard({
    required this.department,
    required this.semester,
    required this.email,
    required this.phone,
  });

  final String department;
  final String semester;
  final String email;
  final String phone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle(title: 'Academic & Contact Information'),
          const SizedBox(height: 16),
          _InfoRow(
            icon: Icons.school_outlined,
            label: 'Department',
            value: department,
          ),
          Divider(height: 36, thickness: 0.7, color: Colors.grey.shade300),
          _InfoRow(
            icon: Icons.menu_book_outlined,
            label: 'Semester',
            value: semester,
          ),
          Divider(height: 36, thickness: 0.7, color: Colors.grey.shade300),
          _InfoRow(
            icon: Icons.email_outlined,
            label: 'Email Address',
            value: email,
          ),
          Divider(height: 36, thickness: 0.7, color: Colors.grey.shade300),
          _InfoRow(
            icon: Icons.phone_outlined,
            label: 'Phone Number',
            value: phone,
          ),
        ],
      ),
    );
  }
}

class _AboutCard extends StatelessWidget {
  const _AboutCard({required this.about});

  final String about;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle(title: 'About Me'),
          const SizedBox(height: 12),
          Text(
            about,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF475467),
                  height: 1.55,
                ),
          ),
        ],
      ),
    );
  }
}

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(24),
    boxShadow: const [
      BoxShadow(
        color: Color(0x1F0F172A),
        blurRadius: 20,
        offset: Offset(0, 8),
      ),
    ],
  );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: const Color(0xFF1D2939),
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFEAF3FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF1565C0), size: 21),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: const Color(0xFF667085),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFF1D2939),
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EditField extends StatelessWidget {
  const _EditField({
    required this.label,
    required this.controller,
    this.maxLines = 1,
  });

  final String label;
  final TextEditingController controller;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}

class _ProfileData {
  const _ProfileData({
    required this.name,
    required this.university,
    required this.department,
    required this.semester,
    required this.email,
    required this.phone,
    required this.about,
  });

  final String name;
  final String university;
  final String department;
  final String semester;
  final String email;
  final String phone;
  final String about;
}

class _EditProfileDialog extends StatefulWidget {
  const _EditProfileDialog({required this.initialProfile});

  final _ProfileData initialProfile;

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _universityController;
  late final TextEditingController _departmentController;
  late final TextEditingController _semesterController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _aboutController;

  @override
  void initState() {
    super.initState();
    final profile = widget.initialProfile;
    _nameController = TextEditingController(text: profile.name);
    _universityController = TextEditingController(text: profile.university);
    _departmentController = TextEditingController(text: profile.department);
    _semesterController = TextEditingController(text: profile.semester);
    _emailController = TextEditingController(text: profile.email);
    _phoneController = TextEditingController(text: profile.phone);
    _aboutController = TextEditingController(text: profile.about);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _universityController.dispose();
    _departmentController.dispose();
    _semesterController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  void _save() {
    Navigator.pop(
      context,
      _ProfileData(
        name: _nameController.text.trim(),
        university: _universityController.text.trim(),
        department: _departmentController.text.trim(),
        semester: _semesterController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        about: _aboutController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Profile'),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _EditField(label: 'Full name', controller: _nameController),
              _EditField(label: 'University', controller: _universityController),
              _EditField(label: 'Department', controller: _departmentController),
              _EditField(label: 'Semester', controller: _semesterController),
              _EditField(label: 'Email address', controller: _emailController),
              _EditField(label: 'Phone number', controller: _phoneController),
              _EditField(
                label: 'About me',
                controller: _aboutController,
                maxLines: 3,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(onPressed: _save, child: const Text('Save Changes')),
      ],
    );
  }
}
