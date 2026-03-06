import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/core/auth_repo.dart';
import 'package:task/cubits/get_profile_cubit.dart';
import 'package:task/cubits/update_cubit.dart';
import 'package:task/models/user_model.dart';
import 'package:task/screens/auth_screens/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  int isProvider = 0;
  UserModel? currentUser;

  void _logout() {
    context.read<AuthRepository>().logout();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GetProfileCubit>().fetchProfile();
    });
  }

  void _setProfileData(UserModel user) {
    currentUser = user;
    nameController.text = user.name;
    lastNameController.text = user.lastName;
    phoneController.text = user.phone;
    emailController.text = user.email;
    addressController.text = user.address;
    pinCodeController.text = user.pinCode;
    isProvider = user.isProvider;
  }

  @override
  void dispose() {
    emailController.dispose();
    nameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    pinCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<GetProfileCubit, GetProfileState>(
          listener: (context, state) {
            if (!mounted) return;
            if (state is GetProfileLoaded) {
              setState(() {
                _setProfileData(state.user);
              });
            } else if (state is GetProfileError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
        ),
        BlocListener<UpdateCubit, UpdateState>(
          listener: (context, state) {
            if (!mounted) return;
            if (state is UpdateSuccess) {
              setState(() {
                _setProfileData(state.user);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile updated successfully.')),
              );
            } else if (state is UpdateError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
        ),
      ],
      child: BlocBuilder<GetProfileCubit, GetProfileState>(
        builder: (context, getProfileState) {
          final profileLoading = getProfileState is GetProfileLoading;
          final updateLoading =
              context.watch<UpdateCubit>().state is UpdateLoading;
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              centerTitle: true,
              title: Text(
                "Profile Screen",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            body: profileLoading
                ? const Center(child: CircularProgressIndicator())
                : GestureDetector(
                    onTap: () {
                      FocusScope.of(context).unfocus();
                    },
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "First Name",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 10),
                              TextFormField(
                                onTapOutside: (event) {
                                  FocusScope.of(context).unfocus();
                                },
                                controller: nameController,
                                keyboardType: TextInputType.name,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Enter a valid first name";
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: "Enter your first name",
                                  prefixIcon: Icon(Icons.person),
                                  fillColor: Colors.grey.shade100,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(16),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Last Name",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 10),
                              TextFormField(
                                onTapOutside: (event) {
                                  FocusScope.of(context).unfocus();
                                },
                                controller: lastNameController,
                                keyboardType: TextInputType.name,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Enter a valid last name";
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: "Enter your last name",
                                  prefixIcon: Icon(Icons.person_outline),
                                  fillColor: Colors.grey.shade100,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(16),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Phone Number",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 10),
                              TextFormField(
                                onTapOutside: (event) {
                                  FocusScope.of(context).unfocus();
                                },
                                controller: phoneController,
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Enter a valid phone number";
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: "Enter your phone number",
                                  prefixIcon: Icon(Icons.phone),
                                  fillColor: Colors.grey.shade100,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(16),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Email",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 10),
                              TextFormField(
                                onTapOutside: (event) {
                                  FocusScope.of(context).unfocus();
                                },
                                controller: emailController,
                                readOnly: true,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) {
                                  const pattern =
                                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
                                  final regex = RegExp(pattern);
                                  if (value == null ||
                                      value.isEmpty ||
                                      !regex.hasMatch(value)) {
                                    return 'Enter a valid email address';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: "Email can't be changed",
                                  prefixIcon: Icon(Icons.email),
                                  fillColor: Colors.grey.shade100,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(16),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Address",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 10),
                              TextFormField(
                                onTapOutside: (event) {
                                  FocusScope.of(context).unfocus();
                                },
                                controller: addressController,
                                keyboardType: TextInputType.streetAddress,
                                decoration: InputDecoration(
                                  hintText: "Enter your address",
                                  prefixIcon: Icon(Icons.home),
                                  fillColor: Colors.grey.shade100,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(16),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Pin Code",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 10),
                              TextFormField(
                                onTapOutside: (event) {
                                  FocusScope.of(context).unfocus();
                                },
                                controller: pinCodeController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: "Enter your pin code",
                                  prefixIcon: Icon(Icons.pin_drop),
                                  fillColor: Colors.grey.shade100,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(16),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "User Type",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 10),
                              SegmentedButton<int>(
                                segments: const [
                                  ButtonSegment<int>(
                                    value: 0,
                                    label: Text('User'),
                                  ),
                                  ButtonSegment<int>(
                                    value: 1,
                                    label: Text('Provider'),
                                  ),
                                ],
                                selected: {isProvider},
                                onSelectionChanged: (selection) {
                                  setState(() {
                                    isProvider = selection.first;
                                  });
                                },
                              ),
                              SizedBox(height: 40),
                              Align(
                                alignment: Alignment.center,
                                child: ElevatedButton(
                                  style: ButtonStyle(
                                    backgroundColor: WidgetStatePropertyAll(
                                      Colors.white,
                                    ),
                                  ),
                                  onPressed:
                                      updateLoading || currentUser == null
                                      ? null
                                      : () {
                                          if (!_formKey.currentState!
                                              .validate()) {
                                            return;
                                          }
                                          final updated = UserModel(
                                            name: nameController.text.trim(),
                                            lastName: lastNameController.text
                                                .trim(),
                                            phone: phoneController.text.trim(),
                                            email: emailController.text.trim(),
                                            address: addressController.text
                                                .trim(),
                                            pinCode: pinCodeController.text
                                                .trim(),
                                            isProvider: isProvider,
                                          );
                                          context
                                              .read<UpdateCubit>()
                                              .updateProfile(updated);
                                        },
                                  child: SizedBox(
                                    width: 300,
                                    height: 50,
                                    child: Center(
                                      child: updateLoading
                                          ? const SizedBox(
                                              width: 22,
                                              height: 22,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ),
                                            )
                                          : Text(
                                              "Update Profile",
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 12),
                              Align(
                                alignment: Alignment.center,
                                child: ElevatedButton(
                                  style: ButtonStyle(
                                    backgroundColor: WidgetStatePropertyAll(
                                      Colors.white,
                                    ),
                                  ),
                                  onPressed: _logout,
                                  child: SizedBox(
                                    width: 300,
                                    height: 50,
                                    child: Center(
                                      child: Text(
                                        "Logout",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 50),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
          );
        },
      ),
    );
  }
}
