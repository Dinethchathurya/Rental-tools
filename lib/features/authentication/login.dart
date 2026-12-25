import 'package:hardware_rental/core/ui.dart';
import 'package:hardware_rental/core/theme/theme.dart';

class Login extends ConsumerStatefulWidget {
  const Login(this.session, {super.key});
  final ValueNotifier<bool> session;
  @override
  ConsumerState<Login> createState() => _LoginState();
}

class _LoginState extends ConsumerState<Login> {
  final form = GlobalKey<FormState>();
  String email = '', password = '';
  bool hidden = true, busy = false;
  String? error;
  Future<void> login() async {
    if (busy || !form.currentState!.validate()) return;
    setState(() => busy = true);
    try {
      final valid = await ref.read(auth).login(email.trim(), password);
      if (!mounted) return;
      if (valid) {
        widget.session.value = true;
      } else {
        error = 'Check your email and password';
      }
    } catch (_) {
      error = 'Unable to sign in. Please retry.';
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final owner =
        ref.watch(ledger).value?.settings.owner.email ?? 'owner@example.test';
    return Scaffold(
      backgroundColor: ink,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Form(
              key: form,
              child: Panel([
                const SizedBox(height: 8),
                const Icon(Icons.handyman_rounded, size: 46, color: teal),
                gap,
                Text(
                  'Toolstead',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const Text(
                  'Sign in to your rental desk',
                  textAlign: TextAlign.center,
                ),
                gap,
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Email'),
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  onChanged: (s) => email = s,
                  validator: (s) => validEmail(s!),
                ),
                gap,
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Password',
                    suffixIcon: IconButton(
                      tooltip: 'Show or hide password',
                      onPressed: () => setState(() => hidden = !hidden),
                      icon: Icon(
                        hidden
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                    ),
                  ),
                  obscureText: hidden,
                  onChanged: (s) => password = s,
                  validator: (s) =>
                      s!.length < 6 ? 'Enter at least 6 characters' : null,
                  onFieldSubmitted: (_) => login(),
                ),
                gap,
                if (error != null)
                  Text(
                    error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                FilledButton(
                  onPressed: busy ? null : login,
                  child: Text(busy ? 'Signing in…' : 'Sign in'),
                ),
                gap,
                Text(
                  'Simulated login • Development only\n$owner  /  rental123',
                  textAlign: TextAlign.center,
                ),
                gap,
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

String? validEmail(String s) =>
    RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(s.trim())
    ? null
    : 'Enter a valid email';
