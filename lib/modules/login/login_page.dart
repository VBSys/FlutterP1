// lib/modules/login/login_page.dart
import 'package:flutter/material.dart';
import './../auth/repositories/auth_repository.dart';
import '../auth/services/auth_service.dart';
import '../../core/exceptions/app_exceptions.dart';
import '../../app/app_routes.dart' as routes;

import 'login_model.dart';
import 'login_controller.dart';

class LoginPage extends StatefulWidget {
  final AuthService authService;
  final AuthRepository authRepository;

  const LoginPage({
    super.key,
    required this.authService,
    required this.authRepository,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _userCtrl = TextEditingController(text: 'kminchelle'); // facilita teste
  final _passCtrl = TextEditingController(text: '0lelplR');
  final _formKey = GlobalKey<FormState>();

  late LoginController _controller;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = LoginController(
      service: widget.authService,
      repository: widget.authRepository,
    );
  }

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    setState(() {
      _error = null;
    });

    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _loading = true);

    final model = LoginModel(
      username: _userCtrl.text,
      password: _passCtrl.text,
    );

    try {
      await _controller.doLogin(model);
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        routes.AppRoutes.home,
        (route) => false,
      );
    } on UnauthorizedException catch (e) {
      setState(() => _error = e.message);
    } on NetworkException catch (e) {
      setState(() => _error = e.message);
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = 'Erro inesperado. Tente novamente.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Campo obrigatório' : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_error != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        _error!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  TextFormField(
                    controller: _userCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Usuário',
                      hintText: 'ex.: kminchelle',
                    ),
                    validator: _required,
                    enabled: !_loading,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _passCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Senha',
                      hintText: 'ex.: 0lelplR',
                    ),
                    obscureText: true,
                    validator: _required,
                    enabled: !_loading,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _loading ? null : _onSubmit,
                      child: _loading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Entrar'),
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
