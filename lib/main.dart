import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  runApp(const BookCabApp());
}

class BookCabApp extends StatelessWidget {
  const BookCabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BookCab Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E88E5)),
        useMaterial3: true,
      ),
      home: const CabBookingScreen(),
    );
  }
}

class CabBookingScreen extends StatefulWidget {
  const CabBookingScreen({super.key});

  @override
  State<CabBookingScreen> createState() => _CabBookingScreenState();
}

class _CabBookingScreenState extends State<CabBookingScreen> {
  // Hardcoded demo points (San Francisco-ish).
  static const LatLng pickup = LatLng(12.988682451387538, 77.73521050264844);
  static const LatLng destination = LatLng(12.975822611218465, 77.61053019457188);

  final Set<Marker> _markers = {
    const Marker(
      markerId: MarkerId('pickup'),
      position: pickup,
      infoWindow: InfoWindow(title: 'Pickup Point'),
    ),
    const Marker(
      markerId: MarkerId('destination'),
      position: destination,
      infoWindow: InfoWindow(title: 'Destination'),
    ),
  };

  final Set<Polyline> _polylines = {
    const Polyline(
      polylineId: PolylineId('route'),
      color: Color(0xFF1E88E5),
      width: 5,
      points: [
        pickup,
         
     LatLng(12.98805, 77.73190),
      LatLng(12.98710, 77.72810),
      LatLng(12.98595, 77.72440),
      LatLng(12.98460, 77.72130),
      LatLng(12.98320, 77.71850),
      LatLng(12.98240, 77.71510),  // slight south
      LatLng(12.98350, 77.71180),  // wiggle west
      LatLng(12.98480, 77.70860),
      LatLng(12.98320, 77.70510),
      LatLng(12.98160, 77.70160),
      LatLng(12.98010, 77.69820),
      LatLng(12.97940, 77.69460),
      LatLng(12.98070, 77.69110),  // S-curve
      LatLng(12.98210, 77.68800),
      LatLng(12.98110, 77.68420),
      LatLng(12.97970, 77.68110),
      LatLng(12.97840, 77.67810),
      LatLng(12.97930, 77.67430),
      LatLng(12.98060, 77.67090),
      LatLng(12.98000, 77.66710),
      LatLng(12.97860, 77.66360),
      LatLng(12.97760, 77.66010),
      LatLng(12.97690, 77.65620),
      LatLng(12.97650, 77.65220),
      LatLng(12.97620, 77.64790),
      LatLng(12.97610, 77.64370),
      LatLng(12.97630, 77.63960),
      LatLng(12.97640, 77.63560),
      LatLng(12.97620, 77.63160),
      LatLng(12.97600, 77.62740),
      LatLng(12.97610, 77.62320),
      LatLng(12.97610, 77.61910),
        destination,
      ],
    ),
  };

  bool get _mapsApiConfigured => true; // set to false to force placeholder

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget _statusBar() {
  return Padding(
    padding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
    child: Row(
      children: [
        Text(
          TimeOfDay.now().format(context), // fallback style
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const Spacer(),
        const Icon(Icons.signal_cellular_alt, size: 16, color: Colors.black87),
        const SizedBox(width: 6),
        const Icon(Icons.wifi, size: 16, color: Colors.black87),
        const SizedBox(width: 6),
        Row(
          children: const [
            Icon(Icons.battery_full, size: 16, color: Colors.black87),
            SizedBox(width: 2),
            Text('96%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    ),
  );
}
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _statusBar(),
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(
                      6,
                    ), // 0 for sharp corners
                    child: Image.asset(
                      'assets/launcher/taxi.jpeg',
                      width: 40,
                      height: 40,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'BookCab',
                    style: theme.textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.help_outline),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: _mapsApiConfigured
                      ? GoogleMap(
                          myLocationButtonEnabled: false,
                          zoomControlsEnabled: false,
                          initialCameraPosition: const CameraPosition(
                            target: pickup,
                            zoom: 13.5,
                          ),
                          markers: _markers,
                          polylines: _polylines,
                        )
                      : _MapPlaceholder(),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Addresses panel
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _AddressRow(
                        icon: Icons.my_location,
                        label: 'Pickup',
                        value: 'ITPL, Whitefield, Bangalore',
                      ),
                      const Divider(height: 24),
                      _AddressRow(
                        icon: Icons.location_on,
                        label: 'Destination',
                        value: 'Queens Ladies Hostel, M.G. Road, Bangalore',
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Confirm button
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const LauncherScreen()),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor:  Colors.yellow,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Confirm Ride',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.black ),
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

class _AddressRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _AddressRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: theme.colorScheme.primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.outline,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const Icon(Icons.edit_outlined, color: Colors.grey),
      ],
    );
  }
}

class _MapPlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final gradient = const LinearGradient(
      colors: [Color(0xFF1E88E5), Color(0xFF42A5F5)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
    return Container(
      decoration: BoxDecoration(gradient: gradient),
      child: Stack(
        children: const [
          Center(child: Icon(Icons.map, size: 120, color: Colors.white70)),
          Positioned(
            left: 30,
            bottom: 30,
            child: _MarkerBadge(icon: Icons.my_location, label: 'Pickup'),
          ),
          Positioned(
            right: 30,
            top: 30,
            child: _MarkerBadge(icon: Icons.location_on, label: 'Destination'),
          ),
        ],
      ),
    );
  }
}

class _MarkerBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MarkerBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: [
            Icon(icon, size: 18, color: const Color(0xFF1E88E5)),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

class LauncherScreen extends StatefulWidget {
  const LauncherScreen({super.key});

  @override
  State<LauncherScreen> createState() => _LauncherScreenState();
}

class _LauncherScreenState extends State<LauncherScreen> {
  Timer? _dialogTimer;

  @override
  void initState() {
    super.initState();
    _dialogTimer = Timer(const Duration(seconds: 0), _showCrashDialog);
  }

  @override
  void dispose() {
    _dialogTimer?.cancel();
    super.dispose();
  }

  void _showCrashDialog() {
    if (!mounted) return;
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        titlePadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
        contentPadding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
        actionsPadding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
        title: const Text('BookCab app has stopped working'),
        content: const Text('Send feedback to help us improve the app.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('CLOSE APP'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F2),
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Your uploaded screenshot fills the screen
            Image.asset('assets/launcher/bg.jpg', fit: BoxFit.cover),

            // Optional invisible overlay to allow tap (if you want to trigger dialog on tap instead of timer)
            // Positioned.fill(
            //   child: Material(
            //     color: Colors.transparent,
            //     child: InkWell(onTap: _showCrashDialog),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}

class DemoAppIcon {
  final String label;
  final IconData icon;
  final Color color;
  const DemoAppIcon(this.label, this.icon, this.color);
}

// Approximate set inspired by your screenshot.
final List<DemoAppIcon> _demoApps = [
  const DemoAppIcon('Messages', Icons.sms, Color(0xFF1E88E5)),
  const DemoAppIcon('Calculator', Icons.calculate, Color(0xFF43A047)),
  const DemoAppIcon('Gallery', Icons.photo, Color(0xFFE53935)),
  const DemoAppIcon('Camera', Icons.camera_alt, Color(0xFFE91E63)),
  const DemoAppIcon('Clock', Icons.access_time, Color(0xFF5E35B1)),
  const DemoAppIcon('Contacts', Icons.person, Color(0xFFEF6C00)),
  const DemoAppIcon('Calendar', Icons.calendar_today, Color(0xFF00897B)),
  const DemoAppIcon('Settings', Icons.settings, Color(0xFF546E7A)),
  const DemoAppIcon('Duolingo', Icons.school, Color(0xFF66BB6A)),
  const DemoAppIcon('Translate', Icons.translate, Color(0xFF1E88E5)),
  const DemoAppIcon('Keep Notes', Icons.lightbulb, Color(0xFFFFA000)),
  const DemoAppIcon('Play Store', Icons.shop_2, Color(0xFF1E88E5)),
  const DemoAppIcon('Photo', Icons.photo_library, Color(0xFF8E24AA)),
  const DemoAppIcon('Finance', Icons.account_balance_wallet, Color(0xFF1E88E5)),
  const DemoAppIcon('More', Icons.apps, Color(0xFF546E7A)),
  const DemoAppIcon('Maps', Icons.map, Color(0xFF1E88E5)),
  const DemoAppIcon('Watch', Icons.ondemand_video, Color(0xFF37474F)),
  const DemoAppIcon('Shopping', Icons.shopping_bag, Color(0xFFF4511E)),
  const DemoAppIcon('Game', Icons.videogame_asset, Color(0xFF8E24AA)),
  const DemoAppIcon('Social Media', Icons.groups, Color(0xFF1E88E5)),
  const DemoAppIcon('Travel', Icons.flight_takeoff, Color(0xFF1976D2)),
  const DemoAppIcon('News', Icons.newspaper, Color(0xFF1565C0)),
  const DemoAppIcon('Health', Icons.favorite, Color(0xFFD81B60)),
  const DemoAppIcon('Business', Icons.work, Color(0xFF3F51B5)),
];
