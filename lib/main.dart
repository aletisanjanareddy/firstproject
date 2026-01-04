import 'package:flutter/material.dart';

void main() {
  runApp(const UniBasketApp());
}

class UniBasketApp extends StatelessWidget {
  const UniBasketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UniBasket',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const WelcomeScreen(),
    );
  }
}
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            color: Colors.blue,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                Text(
                  "Welcome to Unibasket!",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  "Pick your role and simplify your\nDaily essentials",
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Image.asset("assets/images/seller_vector.png", height: 160),
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  child: const Text("Seller"),
                ),
                Image.asset("assets/images/buyer_vector.png", height: 160),
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  child: const Text("Buyer"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.asset("assets/images/signin_vector.png", height: 100),
            const SizedBox(height: 20),
            const Text(
              "Sign in with your mobile",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text("We'll send you a one time password (OTP)"),
            const SizedBox(height: 20),
            TextField(
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                prefixText: "+91 ",
                labelText: "Mobile Number",
                border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const OtpScreen()),
                  );
                },
                child: const Text("Continue"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const BackButton()),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.asset("assets/images/signin_vector.png", height: 100),
            const SizedBox(height: 20),
            const Text(
              "Verify OTP",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text("Enter the 6-digit code"),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                6,
                    (_) => SizedBox(
                  width: 45,
                  child: TextField(
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(counterText: ""),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const VendorScreen()),
                  );
                },
                child: const Text("Verify"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class VendorScreen extends StatefulWidget {
  const VendorScreen({super.key});

  @override
  State<VendorScreen> createState() => _VendorScreenState();
}

class _VendorScreenState extends State<VendorScreen> {
  int _selectedIndex = 1;
  String _selectedFilter = "All";
  final TextEditingController _searchCtrl = TextEditingController();

  final List<Vendor> _vendors = const [
    Vendor(
      name: "Hari Milk Vendors",
      category: "Dairy",
      rating: 4.1,
      distanceKm: 2.4,
      image: "assets/images/person1.png",
    ),
    Vendor(
      name: "Vivek Grocery Supply",
      category: "Grocery",
      rating: 4.5,
      distanceKm: 3.1,
      image: "assets/images/person2.png",
    ),
    Vendor(
      name: "Naveen OG Milk",
      category: "Dairy",
      rating: 4.0,
      distanceKm: 5.0,
      image: "assets/images/person3.png",
    ),
    Vendor(
      name: "Shreya Paper Corner",
      category: "Dairy",
      rating: 4.3,
      distanceKm: 6.0,
      image: "assets/images/person4.png",
    ),
  ];

  final Set<String> _subscribed = {};

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<Vendor> get _filteredVendors {
    final q = _searchCtrl.text.trim().toLowerCase();
    return _vendors.where((v) {
      final matchesText = q.isEmpty || v.name.toLowerCase().contains(q);
      final matchesCat = _selectedFilter == "All" || v.category == _selectedFilter;
      return matchesText && matchesCat;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final vendors = _filteredVendors;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Vendors"),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            // Search box
            TextField(
              controller: _searchCtrl,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Search Vendor",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Filter chips
            Row(
              children: [
                _chip("All"),
                const SizedBox(width: 8),
                _chip("Dairy"),
                const SizedBox(width: 8),
                _chip("Grocery"),
              ],
            ),
            const SizedBox(height: 10),

            // Radius bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.black12),
              ),
              child: Row(
                children: const [
                  Text("Set Radius", style: TextStyle(color: Colors.blue)),
                  Spacer(),
                  Text("Within 5 km", style: TextStyle(color: Colors.black54)),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Vendor list
            Expanded(
              child: ListView.separated(
                itemCount: vendors.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final v = vendors[index];
                  final isSubscribed = _subscribed.contains(v.name);

                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Row(
                      children: [
                        // ✅ Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            v.image,
                            width: 52,
                            height: 52,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 52,
                              height: 52,
                              color: Colors.black12,
                              alignment: Alignment.center,
                              child: const Icon(Icons.image_not_supported),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                v.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(v.category, style: const TextStyle(color: Colors.black54)),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(Icons.star, size: 16, color: Colors.amber),
                                  const SizedBox(width: 4),
                                  Text("${v.rating}"),
                                  const SizedBox(width: 12),
                                  const Icon(Icons.location_on_outlined, size: 16, color: Colors.black54),
                                  const SizedBox(width: 4),
                                  Text("${v.distanceKm} km"),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Subscribe button
                        isSubscribed
                            ? FilledButton(
                          onPressed: () {
                            setState(() => _subscribed.remove(v.name));
                          },
                          style: FilledButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text("Unsubscribe"),
                        )
                            : OutlinedButton(
                          onPressed: () {
                            setState(() => _subscribed.add(v.name));
                          },
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text("Subscribe"),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // Bottom nav like screenshot
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.store_outlined), label: "Vendors"),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), label: "Orders"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }

  Widget _chip(String label) {
    final selected = _selectedFilter == label;
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: selected ? Colors.blue : Colors.black26),
          color: selected ? Colors.blue.withOpacity(.10) : Colors.white,
        ),
        child: Text(label),
      ),
    );
  }
}

class Vendor {
  final String name;
  final String category;
  final double rating;
  final double distanceKm;
  final String image;

  const Vendor({
    required this.name,
    required this.category,
    required this.rating,
    required this.distanceKm,
    required this.image,
  });
}