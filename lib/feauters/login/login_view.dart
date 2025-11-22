import 'package:easacc_task/core/resources/color_manager.dart';
import 'package:flutter/material.dart';
import '../../core/resources/app_strings.dart';
import '../../core/resources/assets_manager.dart';
import '../../core/resources/values_manager.dart';
import '../../core/utils/auth_services.dart';
import '../../core/widgets/social_button.dart';
import '../home/home_view.dart';

class LoginView extends StatefulWidget {
  @override
  _LoginViewState createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  bool _isLoading = false;
  final AuthService _authService = AuthService();

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  Future<void> _loginGoogle() async {
    setState(() => _isLoading = true);

    try {
      final result = await _authService.signInWithGoogle();
      if (result != null && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomeView()),
        );
      }
    } catch (e) {
      _showError(e.toString());
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _loginFacebook() async {
    setState(() => _isLoading = true);

    try {
      final result = await _authService.signInWithFacebook();
      if (result != null && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomeView()),
        );
      }
    } catch (e) {
      _showError(e.toString());
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppPadding.p18),
            child: Column(
              children: [
                SizedBox(height: 30),
                Text(
                  AppStrings.hello,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: ColorManager.primaryColor,
                  ),
                ),
                Text(
                  AppStrings.welcome,
                  style: TextStyle(
                    fontSize: 16,
                    color: ColorManager.grey,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  AppStrings.signinToContinue,
                  style: TextStyle(
                    fontSize: 16,
                    color: ColorManager.grey,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Image.asset(Assets.loginImg),

                SocialButton(
                  onPressed: _isLoading ? null : _loginGoogle,
                  icon: Icons.g_mobiledata_outlined,
                  label: AppStrings.signInWithGoogle,
                  color: ColorManager.grey,
                  textColor: Colors.white,
                ),

                SizedBox(height: 16),

                SocialButton(
                  onPressed: _isLoading ? null : _loginFacebook,
                  icon: Icons.facebook,
                  label: AppStrings.signInWithFacebook,
                  color: ColorManager.primaryColor,
                  textColor: Colors.white,
                ),

                // if (_isLoading) ...[
                //   SizedBox(height: 30),
                //   CircularProgressIndicator(),
                //],
                SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => HomeView()),
                    );
                  },
                  child: Text(
                    AppStrings.continueAsGuest,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: ColorManager.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
