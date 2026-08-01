import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_shopping_app/logic/cubits/profile_cubit.dart';
import 'package:my_shopping_app/presentation/widgets/AppBarSection.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import '../../logic/cubits/auth_cubit.dart';
import '../widgets/profile_photo_dialog.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _changePhoto(BuildContext context) async {
    final option = await showProfilePhotoDialog(context);
    if (option == 'gallery') {
      final status = await Permission.photos.request();
      if (status.isGranted) {
        final picked = await _picker.pickImage(source: ImageSource.gallery);
        if (picked != null) {
          context.read<ProfileCubit>().updateProfileImage(File(picked.path));
        }
      } else if (status.isPermanentlyDenied) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Gallery permission permanently denied. Please enable it in app settings.'),
            action: SnackBarAction(label: 'Settings', onPressed: () => openAppSettings()),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gallery permission denied')));
      }
    } else if (option == 'camera') {
      final cameraStatus = await Permission.camera.request();
      if (cameraStatus.isGranted) {
        final picked = await _picker.pickImage(source: ImageSource.camera);
        if (picked != null) {
          context.read<ProfileCubit>().updateProfileImage(File(picked.path));
        }
      } else if (cameraStatus.isPermanentlyDenied) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Camera permission permanently denied. Please enable it in app settings.'),
            action: SnackBarAction(label: 'Settings', onPressed: () => openAppSettings()),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Camera permission denied')));
      }
    }
  }

  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().getUserDetails(1);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarSection(title: 'Profile',centerTitle: false,),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProfileError) {
            return Center(child: Text(state.message));
          } else if (state is ProfileLoaded) {
            final user = state.user;
            final localImage = state.localProfileImage;
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: GestureDetector(
                      onTap: () => _changePhoto(context),
                      child: CircleAvatar(
                        radius: 60,
                        backgroundImage: localImage != null && localImage.existsSync()
                            ? FileImage(localImage)
                            : const AssetImage('assets/ic_profile_user.png'),
                        child: Align(
                          alignment: Alignment.bottomRight,
                          child: Container(
                            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                            child: const Padding(
                              padding: EdgeInsets.all(6.0),
                              child: Icon(Icons.camera_alt, color: Colors.blue, size: 24),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  Text(user.username, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(user.email, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 8),
                  // If address is available in user, show it. Otherwise, show a placeholder.
                  Text('Address: ...', style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 8),
                  Text('Other details: ...', style: const TextStyle(fontSize: 16, color: Colors.grey)),
                ],
              ),
            );
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}
