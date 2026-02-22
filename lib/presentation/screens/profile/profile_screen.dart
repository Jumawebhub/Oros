import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/custom_text_field.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _isEditing = false;
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final user = ref.watch(currentUserProvider);
    if (_nameController.text.isEmpty && user != null) {
      _nameController.text = user.name;
      _emailController.text = user.email;
      _phoneController.text = user.phone;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
    });
    // In a real app, save changes here if toggling off
    if (!_isEditing) {
      // ref.read(authProvider.notifier).updateProfile(...)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully!')),
      );
    }
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.pop();
              ref.read(authProvider.notifier).logout();
              context.go('/login');
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.check : Icons.edit),
            onPressed: _toggleEdit,
            tooltip: _isEditing ? 'Save' : 'Edit',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Avatar
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.primary.withOpacity(0.1),
                    child: Text(
                      _nameController.text.isNotEmpty ? _nameController.text[0].toUpperCase() : 'U',
                      style: const TextStyle(fontSize: 40, color: AppColors.primary),
                    ),
                  ),
                  if (_isEditing)
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Info Section
            CustomTextField(
              controller: _nameController,
              label: 'Full Name',
              enabled: _isEditing,
              prefixIcon: const Icon(Icons.person),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _emailController,
              label: 'Email Address',
              enabled: false, // Email usually read-only
              prefixIcon: const Icon(Icons.email),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _phoneController,
              label: 'Phone Number',
              enabled: _isEditing,
              prefixIcon: const Icon(Icons.phone),
            ),
            const SizedBox(height: 32),

            // Payment Methods
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Payment Methods',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            _buildPaymentTile(
              icon: Icons.mobile_friendly, // Pseudo M-Pesa icon
              title: 'M-Pesa',
              subtitle: 'Linked: +254 7... 123',
              color: Colors.green,
            ),
            const SizedBox(height: 12),
            _buildPaymentTile(
              icon: Icons.credit_card,
              title: 'Bank Card',
              subtitle: 'Not linked',
              color: Colors.orange,
              isLinked: false,
            ),
            
            const SizedBox(height: 32),

            // Theme Settings
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Appearance',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Theme.of(context).dividerTheme.color ?? Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  _buildThemeTile(
                    title: 'System Default',
                    mode: ThemeMode.system,
                    icon: Icons.brightness_auto,
                  ),
                  const Divider(height: 1),
                  _buildThemeTile(
                    title: 'Light Mode',
                    mode: ThemeMode.light,
                    icon: Icons.light_mode,
                  ),
                  const Divider(height: 1),
                  _buildThemeTile(
                    title: 'Dark Mode',
                    mode: ThemeMode.dark,
                    icon: Icons.dark_mode,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 48),
            
            // Logout
            CustomButton(
              text: 'Logout',
              onPressed: _logout,
              backgroundColor: Colors.red.shade50,
              textColor: Colors.red,
              isOutlined: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    bool isLinked = true,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).dividerTheme.color ?? Colors.grey.shade300),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: isLinked
            ? const Icon(Icons.check_circle, color: Colors.green)
            : TextButton(
                onPressed: () {},
                child: const Text('Link'),
              ),
      ),
    );
  }

  Widget _buildThemeTile({
    required String title,
    required ThemeMode mode,
    required IconData icon,
  }) {
    final currentTheme = ref.watch(themeProvider);
    final isSelected = currentTheme == mode;

    return ListTile(
      leading: Icon(icon, color: isSelected ? AppColors.primary : null),
      title: Text(title),
      trailing: isSelected
          ? const Icon(Icons.check, color: AppColors.primary)
          : null,
      onTap: () => ref.read(themeProvider.notifier).setTheme(mode),
    );
  }
}
