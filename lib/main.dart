import 'package:flutter/material.dart';

void main() => runApp(const SizaApp());

class SizaApp extends StatelessWidget {
  const SizaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SIZA',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3157D5)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),
        cardTheme: const CardThemeData(
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(14)),
          ),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              Container(
                width: 74,
                height: 74,
                decoration: BoxDecoration(
                  color: const Color(0xFF3157D5),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(Icons.handyman_rounded, color: Colors.white, size: 40),
              ),
              const SizedBox(height: 24),
              const Text('SIZA', style: TextStyle(fontSize: 38, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              const Text(
                'Trusted local services, when you need them.',
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
              const SizedBox(height: 36),
              FilledButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const MainShell()),
                ),
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
                child: const Text('Continue as Customer'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProviderRegistrationScreen()),
                ),
                style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(54)),
                child: const Text('Register as Service Provider'),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  final pages = const [HomeScreen(), BookingsScreen(), ProviderJobsScreen(), ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), selectedIcon: Icon(Icons.calendar_month), label: 'Bookings'),
          NavigationDestination(icon: Icon(Icons.work_outline), selectedIcon: Icon(Icons.work), label: 'Jobs'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const services = [
    ('Plumbing', Icons.plumbing),
    ('Electrical', Icons.electrical_services),
    ('Cleaning', Icons.cleaning_services),
    ('Gardening', Icons.grass),
    ('Handyman', Icons.handyman),
    ('Moving', Icons.local_shipping),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Good afternoon', style: TextStyle(fontSize: 14, color: Colors.black54)),
            Text('What do you need help with?', style: TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const TextField(
            decoration: InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search services or providers'),
          ),
          const SizedBox(height: 24),
          const Text('Services', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: .95,
            ),
            itemCount: services.length,
            itemBuilder: (_, i) {
              final item = services[i];
              return InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ServiceProvidersScreen(category: item.$1)),
                ),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(item.$2, size: 34, color: const Color(0xFF3157D5)),
                        const SizedBox(height: 10),
                        Text(item.$1, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          const Text('Recommended providers', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          const ProviderCard(name: 'Thabo Mokoena', service: 'Plumber', rating: 4.9, distance: '2.1 km'),
          const SizedBox(height: 12),
          const ProviderCard(name: 'Lerato Services', service: 'Cleaning', rating: 4.8, distance: '3.7 km'),
        ],
      ),
    );
  }
}

class ProviderCard extends StatelessWidget {
  final String name;
  final String service;
  final double rating;
  final String distance;
  const ProviderCard({super.key, required this.name, required this.service, required this.rating, required this.distance});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: const CircleAvatar(radius: 28, child: Icon(Icons.person)),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text('$service • ⭐ $rating • $distance'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProviderDetailsScreen(name: name, service: service, rating: rating))),
      ),
    );
  }
}

class ServiceProvidersScreen extends StatelessWidget {
  final String category;
  const ServiceProvidersScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const TextField(decoration: InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search providers')),
          const SizedBox(height: 18),
          ProviderCard(name: 'Thabo Mokoena', service: category, rating: 4.9, distance: '2.1 km'),
          const SizedBox(height: 12),
          ProviderCard(name: 'Sizwe Projects', service: category, rating: 4.7, distance: '4.3 km'),
        ],
      ),
    );
  }
}

class ProviderDetailsScreen extends StatelessWidget {
  final String name;
  final String service;
  final double rating;
  const ProviderDetailsScreen({super.key, required this.name, required this.service, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provider details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 48)),
          const SizedBox(height: 16),
          Text(name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
          Text('$service • ⭐ $rating', textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 24),
          const Card(child: Padding(padding: EdgeInsets.all(18), child: Text('Experienced and verified service provider. Available across nearby areas with competitive call-out pricing.'))),
          const SizedBox(height: 14),
          const ListTile(leading: Icon(Icons.verified, color: Colors.green), title: Text('Verified provider')),
          const ListTile(leading: Icon(Icons.payments_outlined), title: Text('Call-out from R350')),
          const ListTile(leading: Icon(Icons.location_on_outlined), title: Text('Serves within 15 km')),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookingRequestScreen(providerName: name, service: service))),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            child: const Text('Request service'),
          ),
        ],
      ),
    );
  }
}

class BookingRequestScreen extends StatelessWidget {
  final String providerName;
  final String service;
  const BookingRequestScreen({super.key, required this.providerName, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Request service')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('$providerName • $service', style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 18),
          const TextField(maxLines: 4, decoration: InputDecoration(labelText: 'Describe the problem')),
          const SizedBox(height: 14),
          const TextField(decoration: InputDecoration(labelText: 'Service address', prefixIcon: Icon(Icons.location_on_outlined))),
          const SizedBox(height: 14),
          const TextField(decoration: InputDecoration(labelText: 'Preferred date & time', prefixIcon: Icon(Icons.schedule))),
          const SizedBox(height: 14),
          OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.add_a_photo_outlined), label: const Text('Add photos')),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text('Request submitted'),
                content: const Text('The provider will be notified. You can track the request under Bookings.'),
                actions: [TextButton(onPressed: () => Navigator.popUntil(context, (r) => r.isFirst), child: const Text('Done'))],
              ),
            ),
            child: const Text('Submit request'),
          ),
        ],
      ),
    );
  }
}

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My bookings')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: const [
          BookingTile(ref: 'SIZA-1024', service: 'Plumbing', provider: 'Thabo Mokoena', status: 'Accepted'),
          SizedBox(height: 12),
          BookingTile(ref: 'SIZA-1018', service: 'Cleaning', provider: 'Lerato Services', status: 'Completed'),
        ],
      ),
    );
  }
}

class BookingTile extends StatelessWidget {
  final String ref;
  final String service;
  final String provider;
  final String status;
  const BookingTile({super.key, required this.ref, required this.service, required this.provider, required this.status});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(ref, style: const TextStyle(fontWeight: FontWeight.w800)), Chip(label: Text(status))]),
            Text(service, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            Text(provider, style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}

class ProviderJobsScreen extends StatelessWidget {
  const ProviderJobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provider jobs')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('New job request', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                SizedBox(height: 8),
                Text('Blocked kitchen sink • Pretoria East'),
                SizedBox(height: 4),
                Text('Today, 17:30', style: TextStyle(color: Colors.black54)),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('Decline'))),
            const SizedBox(width: 12),
            Expanded(child: FilledButton(onPressed: () {}, child: const Text('Accept'))),
          ]),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const ListTile(leading: CircleAvatar(child: Icon(Icons.person)), title: Text('Dumisani'), subtitle: Text('Customer account')),
          const SizedBox(height: 12),
          Card(
            child: Column(children: [
              const ListTile(leading: Icon(Icons.person_outline), title: Text('Personal details'), trailing: Icon(Icons.chevron_right)),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.badge_outlined),
                title: const Text('Become a service provider'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProviderRegistrationScreen())),
              ),
              const Divider(height: 1),
              const ListTile(leading: Icon(Icons.location_on_outlined), title: Text('Saved addresses'), trailing: Icon(Icons.chevron_right)),
              const Divider(height: 1),
              const ListTile(leading: Icon(Icons.help_outline), title: Text('Help & support'), trailing: Icon(Icons.chevron_right)),
            ]),
          ),
        ],
      ),
    );
  }
}

class ProviderRegistrationScreen extends StatefulWidget {
  const ProviderRegistrationScreen({super.key});

  @override
  State<ProviderRegistrationScreen> createState() => _ProviderRegistrationScreenState();
}

class _ProviderRegistrationScreenState extends State<ProviderRegistrationScreen> {
  int step = 0;
  final steps = const ['Account', 'Personal', 'Services', 'Location', 'Documents', 'Review'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provider registration')),
      body: Stepper(
        currentStep: step,
        onStepContinue: () {
          if (step < steps.length - 1) {
            setState(() => step++);
          } else {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text('Application submitted'),
                content: const Text('Your provider application is now pending SIZA admin verification.'),
                actions: [TextButton(onPressed: () => Navigator.popUntil(context, (r) => r.isFirst), child: const Text('Done'))],
              ),
            );
          }
        },
        onStepCancel: step == 0 ? null : () => setState(() => step--),
        controlsBuilder: (context, details) => Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Row(children: [
            Expanded(child: FilledButton(onPressed: details.onStepContinue, child: Text(step == steps.length - 1 ? 'Submit application' : 'Continue'))),
            if (step > 0) ...[
              const SizedBox(width: 12),
              Expanded(child: OutlinedButton(onPressed: details.onStepCancel, child: const Text('Back'))),
            ]
          ]),
        ),
        steps: [
          Step(title: const Text('Account'), isActive: step >= 0, content: const Column(children: [TextField(decoration: InputDecoration(labelText: 'Mobile number')), SizedBox(height: 12), TextField(decoration: InputDecoration(labelText: 'Email'))])),
          Step(title: const Text('Personal details'), isActive: step >= 1, content: const Column(children: [TextField(decoration: InputDecoration(labelText: 'Full name')), SizedBox(height: 12), TextField(decoration: InputDecoration(labelText: 'ID / Passport number')), SizedBox(height: 12), TextField(decoration: InputDecoration(labelText: 'Business name (optional)'))])),
          // Step(title: const Text('Services'), isActive: step >= 2, content: const Column(children: [DropdownButtonFormField(items: [DropdownMenuItem(value: 'Plumbing', child: Text('Plumbing')), DropdownMenuItem(value: 'Electrical', child: Text('Electrical')), DropdownMenuItem(value: 'Cleaning', child: Text('Cleaning'))], onChanged: null, decoration: InputDecoration(labelText: 'Primary service')), SizedBox(height: 12), TextField(decoration: InputDecoration(labelText: 'Years of experience'))])),
          Step(title: const Text('Location'), isActive: step >= 3, content: const Column(children: [TextField(decoration: InputDecoration(labelText: 'Business / home address')), SizedBox(height: 12), TextField(decoration: InputDecoration(labelText: 'Service radius (km)'))])),
          Step(title: const Text('Documents'), isActive: step >= 4, content: Column(children: [OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.upload_file), label: const Text('Upload ID document')), const SizedBox(height: 10), OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.upload_file), label: const Text('Upload certificates')), const SizedBox(height: 10), OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.photo_library_outlined), label: const Text('Upload work portfolio'))])),
          Step(title: const Text('Review'), isActive: step >= 5, content: const Card(child: Padding(padding: EdgeInsets.all(16), child: Text('Review your provider information, service category, service area and uploaded documents before submitting.')))),
        ],
      ),
    );
  }
}
