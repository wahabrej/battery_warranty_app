import 'dart:io';
import 'package:bettery_warranty/utils/route_name.dart';
import 'package:bettery_warranty/view_model/login_screen_provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:bettery_warranty/view_model/edit_profile_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../utils/utils.dart';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  _ProfileEditScreenState createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;
  late String _profileImage;

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();

    final profileProvider = context.read<EditProfileScreenProvider>();

    _nameController = TextEditingController(text: profileProvider.name);
    _emailController = TextEditingController(text: profileProvider.email);
    _phoneController = TextEditingController(text: profileProvider.phone);
    _addressController = TextEditingController(text: profileProvider.address);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final profileProvider = context.watch<EditProfileScreenProvider>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () {
            context.read<EditProfileScreenProvider>().onCancel();
            Navigator.pop(context);
          },
          child: Padding(
            padding: EdgeInsets.only(left: 15),
            child: Container(
              width: 48.w,
              height: 48.h,
              margin: EdgeInsets.only(left: 5.w, top: 5.h),
              decoration: BoxDecoration(
                  color: Color(0xFFF6F8FA), shape: BoxShape.circle),
              child: Center(
                child: Icon(Icons.arrow_back),
              ),
            ),
          ),
          //  icon: Icon(Icons.arrow_back),
        ),
        title: Container(
          margin: EdgeInsets.only(top: 10.h),
          child: Text(
            "Modifier le Profil",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontSize: 20.sp,
                  color: Color(0xff1D1F2C),
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 28.w, right: 28.w, top: 20.h),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Color(0xffBFBFBF),
                        width: 1.0,
                      ),
                    ),
                    child: Consumer2<LoginScreenProvider,
                            EditProfileScreenProvider>(
                        builder: (_, loginScreenProvider,
                            editProfileScreenProvider, child) {
                      return ClipOval(
                        child: editProfileScreenProvider.tempImage != null
                            ? Image.file(
                                File(editProfileScreenProvider.tempImage!.path),
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              )
                            : loginScreenProvider.userData?.user?.image != null
                                ? Image.network(
                                    loginScreenProvider.userData!.user!.image ??
                                        "",
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.cover,
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                      if (loadingProgress == null)
                                        return child; // Image is fully loaded
                                      return Center(
                                        child: CircularProgressIndicator(
                                          value: loadingProgress
                                                      .expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  (loadingProgress
                                                          .expectedTotalBytes ??
                                                      1)
                                              : null,
                                        ),
                                      );
                                    },
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(Icons
                                          .error); // Show an error icon if the image fails to load
                                    },
                                  )
                                : Image.asset(
                                    'assets/images/default_profile_pic.png',
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.cover,
                                  ),
                      );
                    }),
                  ),
                  Positioned(
                    top: 50,
                    right: -2,
                    child: GestureDetector(
                      onTap: () {
                        Utils.customImagePickerOption(
                          context: context,
                          providerClassInstances:
                              context.read<EditProfileScreenProvider>(),
                        );
                        //profileProvider.pickImage();
                      },
                      child: Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Color(0xffFFFFFF),
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: Colors.transparent, width: 1),
                        ),
                        child: Container(
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Color(0xff382F2C),
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: Colors.transparent, width: 1),
                          ),
                          child: Image.asset(
                            'assets/icons/add.png',
                            height: 19,
                            width: 19,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Text(
                "Changer de Photo",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff1D1F2C),
                    ),
              ),
              SizedBox(height: 16.h),
              buildInputField(
                enabled: true,
                context,
                label: "Nom",
                controller: _nameController,
                onChanged: (value) {
                  context.read<EditProfileScreenProvider>().onTextChanged(
                        _nameController.text,
                        _emailController.text,
                        _phoneController.text,
                        _addressController.text,
                      );
                },
              ),
              SizedBox(height: 20.h),
              buildInputField(
                enabled: false,
                context,
                label: "Email",
                controller: _emailController,
                onChanged: (value) {
                  context.read<EditProfileScreenProvider>().onTextChanged(
                        _nameController.text,
                        _emailController.text,
                        _phoneController.text,
                        _addressController.text,
                      );
                },
              ),
              SizedBox(height: 20.h),
              buildInputField(
                enabled: false,
                context,
                label: "Phone",
                controller: _phoneController,
                onChanged: (value) {
                  context.read<EditProfileScreenProvider>().onTextChanged(
                        _nameController.text,
                        _emailController.text,
                        _phoneController.text,
                        _addressController.text,
                      );
                },
              ),

              //============================================================================================
              SizedBox(height: 20.h),
              buildInputField(
                enabled: true,
                context,
                label: "Adresse",
                controller: _addressController,
                onChanged: (value) {
                  context.read<EditProfileScreenProvider>().onTextChanged(
                        _nameController.text,
                        _emailController.text,
                        _phoneController.text,
                        _addressController.text,
                      );
                },
              ),
              SizedBox(height: 30.h),
              Consumer<EditProfileScreenProvider>(
                  builder: (_, editProfileScreenProvider, child) {
                return editProfileScreenProvider.isUpdateButtonLoading
                    ? Center(
                        child: CircularProgressIndicator(color: Colors.blue),
                      )
                    : ValueListenableBuilder<bool>(
                        valueListenable:
                            context.read<EditProfileScreenProvider>().canSubmit,
                        builder: (cntext, canSubmit, child) {
                          return GestureDetector(
                            onTap: !canSubmit
                                ? () {}
                                : () async {
                                    if (_emailController.text.isNotEmpty &&
                                        _nameController.text.isNotEmpty &&
                                        _addressController.text.isNotEmpty) {
                                      await editProfileScreenProvider
                                          .onSubmit();
                                      //   onUpdate();
                                      if (editProfileScreenProvider
                                          .isUpdatedSuccessfully) {
                                        Navigator.pushReplacementNamed(context,
                                            '/${RouteName.parentScreen}');
                                        debugPrint("\n\nSuccess \n\n");
                                        // if (mounted) {
                                        //   Navigator.of(context).pop();
                                        //   debugPrint("After Navigator pop");
                                        // } else {
                                        //   debugPrint(
                                        //       "Context is not mounted, skipping pop");
                                        // }
                                      }
                                    }
                                  },
                            child: Container(
                              width: 335.w,
                              height: 56.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.r),
                                color: canSubmit
                                    ? const Color(0xFFE11E1B)
                                    : Colors.grey.withOpacity(0.3),
                              ),
                              child: Center(
                                child: Text(
                                  "Terminé",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: canSubmit
                                            ? Colors.white
                                            : Colors.black54,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInputField(BuildContext context,
      {required String label,
      required TextEditingController controller,
      required Function(String) onChanged,
      required bool enabled}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Color(0xff777E90),
                fontSize: 10.sp,
                fontWeight: FontWeight.w400),
          ),
          TextField(
            enabled: enabled,
            controller: controller,
            onChanged: onChanged,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Color(0xff141416),
                ),
            decoration: InputDecoration(
              labelStyle: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: Color(0xff777E90)),
              hintText: controller.text,
              hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 14.sp,
                  color: Color(0xff141416),
                  fontWeight: FontWeight.w900),
              border: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xffE9E9EA)),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xffE9E9EA)),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xffE9E9EA), width: 2.0),
              ),
              contentPadding:
                  EdgeInsets.only(left: 2.w, top: 16.h, bottom: 16.h),
            ),
          ),
        ],
      ),
    );
  }
}
