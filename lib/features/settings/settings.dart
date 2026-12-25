import 'package:hardware_rental/core/ui.dart';
import 'package:hardware_rental/features/authentication/login.dart';

Widget settings(
  BuildContext c,
  WidgetRef ref,
  Ledger l,
  ValueNotifier<bool> session,
) {
  final s = l.settings;
  void update() => edit(
    c,
    l,
    'Business settings',
    (f) => [
      f.field('Business name', initial: s.name),
      f.field('Contact', initial: s.contact),
      f.field('Owner', initial: s.owner.name),
      f.field('Email', initial: s.owner.email, validate: validEmail),
      f.pick('Currency', {
        for (final v in ['LKR', 'USD', 'INR', 'EUR', 'GBP']) v: v,
      }, initial: s.currency),
      const Text(
        'Currency changes the display label for all records. No exchange conversion is performed.',
      ),
      f.pick('Minimum rental days', {
        for (int i = 1; i <= 7; i++) i: '$i',
      }, initial: s.minimum),
      const Text(
        'New rentals only. The agreed term is charged even on early return.',
      ),
    ],
    (f) => l.copyWith(
      settings: s.copyWith(
        name: f.str('Business name'),
        contact: f.str('Contact'),
        currency: f.get('Currency'),
        minimum: f.get('Minimum rental days'),
        owner: User(name: f.str('Owner'), email: f.str('Email')),
      ),
    ),
  );
  return FlowGrid([
    Panel([
      pair('Business', s.name),
      pair('Contact', s.contact),
      pair('Currency', s.currency),
      pair('Minimum days', '${s.minimum}'),
      gap,
      action('Edit settings', update, Icons.edit_outlined),
    ], title: 'Rental desk'),
    Panel([
      pair('Owner', s.owner.name),
      pair('Email', s.owner.email),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: const Text('Dark theme'),
        value: s.dark,
        onChanged: (v) => change(
          c,
          ref,
          l,
          () => l.copyWith(settings: s.copyWith(dark: v)),
          'Theme updated',
        ),
      ),
      const Text('Simulated session • Changes reset on restart.'),
      gap,
      OutlinedButton.icon(
        onPressed: () async {
          await ref.read(auth).logout();
          if (c.mounted) session.value = false;
        },
        icon: const Icon(Icons.logout),
        label: const Text('Log out'),
      ),
    ], title: 'Profile'),
  ]);
}
