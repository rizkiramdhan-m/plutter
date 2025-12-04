import 'package:backend_rpl/cubit/create_users/create_user_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool _autoValidate = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _namaController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _registerUser() async {
    if (!_formKey.currentState!.validate()) {
      setState(() {
        _autoValidate = true;
      });
      return;
    }

    context.read<CreateUserCubit>().createUser(
          nama: _namaController.text.trim(),
          username: _usernameController.text.trim(),
          password: _passwordController.text,
        );
  }

  void _showMessage(String msg, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: const TextStyle(color: Colors.white)),
        backgroundColor: error ? Colors.red : Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: BlocListener<CreateUserCubit, CreateUserCubitState>(
        listener: (context, state) {
          state.maybeWhen(
            failure: (errorMessage) {
              Navigator.of(context).maybePop();
              _showMessage(errorMessage, error: true);
            },
            success: (dataUser) {
              Navigator.of(context).maybePop();
              _showMessage("Register berhasil");
              Future.delayed(const Duration(milliseconds: 1500), () {
                if (mounted) Navigator.of(context).pop();
              });
            },
            orElse: () {},
          );
        },
        child: Stack(
          children: [
            Positioned.fill(
              child: SvgPicture.asset(
                'assets/images/auth.svg',
                fit: BoxFit.cover,
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    color: Theme.of(context).colorScheme.surface,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 26),
                      child: Form(
                        key: _formKey,
                        autovalidateMode: _autoValidate
                            ? AutovalidateMode.always
                            : AutovalidateMode.disabled,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              backgroundColor:
                                  Theme.of(context).colorScheme.primary,
                              radius: 26,
                              child: const Icon(Icons.person_add,
                                  color: Colors.white, size: 28),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Buat Akun',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                            ),
                            const SizedBox(height: 18),

                            // Nama
                            Align(
                              alignment: Alignment.centerLeft,
                              child: const Text('Nama',
                                  style:
                                      TextStyle(fontWeight: FontWeight.w600)),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _namaController,
                              decoration: InputDecoration(
                                hintText: 'Masukkan nama lengkap',
                                prefixIcon: const Icon(Icons.person),
                                filled: true,
                                fillColor: Theme.of(context).brightness ==
                                        Brightness.light
                                    ? Colors.grey.shade100
                                    : Colors.grey.shade800,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty)
                                  return 'Nama wajib diisi';
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),

                            // Username
                            Align(
                              alignment: Alignment.centerLeft,
                              child: const Text('Username',
                                  style:
                                      TextStyle(fontWeight: FontWeight.w600)),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _usernameController,
                              decoration: InputDecoration(
                                hintText: 'Masukkan username',
                                prefixIcon: const Icon(Icons.alternate_email),
                                filled: true,
                                fillColor: Theme.of(context).brightness ==
                                        Brightness.light
                                    ? Colors.grey.shade100
                                    : Colors.grey.shade800,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none),
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty)
                                  return 'Username wajib diisi';
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),

                            // Password
                            Align(
                              alignment: Alignment.centerLeft,
                              child: const Text('Password',
                                  style:
                                      TextStyle(fontWeight: FontWeight.w600)),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                hintText: 'Password minimal 6 karakter',
                                prefixIcon: const Icon(Icons.lock),
                                filled: true,
                                fillColor: Theme.of(context).brightness ==
                                        Brightness.light
                                    ? Colors.grey.shade100
                                    : Colors.grey.shade800,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none),
                                suffixIcon: IconButton(
                                  icon: Icon(_obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility),
                                  onPressed: () => setState(() =>
                                      _obscurePassword = !_obscurePassword),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty)
                                  return 'Password wajib diisi';
                                if (value.length < 6)
                                  return 'Minimal 6 karakter';
                                return null;
                              },
                            ),

                            const SizedBox(height: 20),
                            BlocBuilder<CreateUserCubit, CreateUserCubitState>(
                                builder: (context, state) {
                              final isLoading = state.maybeWhen(
                                  loading: () => true, orElse: () => false);
                              return SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10))),
                                  onPressed:
                                      isLoading ? null : () => _registerUser(),
                                  child: isLoading
                                      ? SizedBox(
                                          width: 22,
                                          height: 22,
                                          child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation(
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .onPrimary),
                                              strokeWidth: 2.6))
                                      : const Text('Daftar',
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16)),
                                ),
                              );
                            }),

                            const SizedBox(height: 12),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text('Sudah punya akun?'),
                                  TextButton(
                                      onPressed: () =>
                                          Navigator.of(context).maybePop(),
                                      child: const Text('Masuk'))
                                ])
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
