import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'signup_screen.dart';

// ===========================================================
// LOGIN SCREEN
// 
// This is a StatefulWidget because it needs to track things
// that change over time (what the user types, whether we're
// loading, etc). In Flutter:
//   - StatelessWidget = never changes (a label, an icon)
//   - StatefulWidget = has data that changes (forms, toggles)
// ===========================================================

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // -----------------------------------------------------------
  // Controllers: these capture what the user types into each
  // text field. Like a variable that's always synced with
  // the text field's current value.
  // -----------------------------------------------------------
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Tracks whether we're currently waiting for Supabase to respond.
  // When true, we show a loading spinner instead of the button text.
  bool _isLoading = false;

  // -----------------------------------------------------------
  // SIGN IN METHOD
  // This runs when the user taps the "Sign in" button.
  // It sends the email and password to Supabase and handles
  // success or failure.
  // -----------------------------------------------------------
  Future<void> _signIn() async {
    // setState tells Flutter "something changed, redraw the screen"
    // We set _isLoading to true so the button shows a spinner
    setState(() => _isLoading = true);

    try {
      // This is the actual Supabase call — one line to sign in!
      await Supabase.instance.client.auth.signInWithPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      // If we get here, login succeeded.
      // We'll add navigation to the dashboard later.
      // For now, just show a success message.
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Signed in successfully!')),
        );
      }
    } on AuthException catch (error) {
      // AuthException = Supabase-specific error (wrong password, etc)
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.message)),
        );
      }
    } catch (error) {
      // Any other unexpected error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('An unexpected error occurred')),
        );
      }
    } finally {
      // Always turn off loading, whether it succeeded or failed
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  // -----------------------------------------------------------
  // DISPOSE
  // Clean up controllers when this screen is removed from memory.
  // If you create a controller, always dispose it. This prevents
  // memory leaks — like closing a file after reading it.
  // -----------------------------------------------------------
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // -----------------------------------------------------------
  // BUILD METHOD
  // This is where you describe what the screen looks like.
  // Flutter calls this method every time setState() is called,
  // and it redraws only the parts that changed.
  // -----------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // SafeArea keeps content below the phone's status bar
        // and above the bottom navigation area
        child: Center(
          child: SingleChildScrollView(
            // SingleChildScrollView makes the screen scrollable
            // if the keyboard covers the form fields
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ---- APP NAME ----
                Text(
                  'PaySplit',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),

                // ---- TAGLINE ----
                Text(
                  'Where should your money go?',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),

                // ---- EMAIL FIELD ----
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  // autofillHints helps password managers fill this in
                  autofillHints: const [AutofillHints.email],
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 16),

                // ---- PASSWORD FIELD ----
                TextField(
                  controller: _passwordController,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock_outlined),
                  ),
                  obscureText: true, // hides the password with dots
                  textInputAction: TextInputAction.done,
                  // Pressing "done" on keyboard triggers sign in
                  onSubmitted: (_) => _signIn(),
                ),
                const SizedBox(height: 24),

                // ---- SIGN IN BUTTON ----
                FilledButton(
                  // Disable button while loading (passing null disables it)
                  onPressed: _isLoading ? null : _signIn,
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Sign in'),
                ),
                const SizedBox(height: 16),

                // ---- LINK TO SIGN UP ----
                TextButton(
                  onPressed: () {
                    // Navigator.push slides to a new screen
                    // MaterialPageRoute wraps the screen in a
                    // standard slide-from-right animation
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignupScreen(),
                      ),
                    );
                  },
                  child: const Text("Don't have an account? Sign up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}