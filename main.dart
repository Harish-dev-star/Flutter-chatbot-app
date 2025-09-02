import 'package:flutter/material.dart';

void main() => runApp(AgriChatBotApp());

class AgriChatBotApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agri ChatBot',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.green[50],
      ),
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ----------------------------- LOGIN SCREEN -----------------------------
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  String _error = '';

  void _login() {
    if (_userController.text.trim() == 'farmer' &&
        _passController.text.trim() == '1234') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => ChatScreen()),
      );
    } else {
      setState(() {
        _error = 'Invalid username or password';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 420),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green.shade300, Colors.green.shade700],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.agriculture, size: 80, color: Colors.white),
              const SizedBox(height: 16),
              const Text(
                "Agri ChatBot Login",
                style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _userController,
                decoration: const InputDecoration(
                  hintText: "Username (farmer)",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _passController,
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: "Password (1234)",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _login,
                icon: const Icon(Icons.login),
                label: const Text("Login"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.green,
                  minimumSize: const Size.fromHeight(44),
                ),
              ),
              if (_error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    _error,
                    style: const TextStyle(color: Colors.redAccent),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ----------------------------- DATA MODEL & STORE -----------------------------
class AgriProfile {
  final String pin;
  final String area;
  final String soil;
  final String rainfall; // typical pattern
  final String weatherNow; // simulated weather summary
  final String seasonalGuide; // Kharif/Rabi/Summer quick guide
  final List<String> recommendedCrops;
  final String notes;

  const AgriProfile({
    required this.pin,
    required this.area,
    required this.soil,
    required this.rainfall,
    required this.weatherNow,
    required this.seasonalGuide,
    required this.recommendedCrops,
    required this.notes,
  });
}

// Example PIN-to-PIN dataset (you can expand this easily)
final Map<String, AgriProfile> kPinAgriDB = {
  // Pollachi, TN
  '642001': AgriProfile(
    pin: '642001',
    area: 'Pollachi, Coimbatore (TN)',
    soil: 'Red loam, lateritic patches; well-drained',
    rainfall: 'Southwest & Northeast monsoon; ~700–900 mm/year',
    weatherNow: 'Warm and breezy; ~27–32°C daytime; humidity moderate-high',
    seasonalGuide:
        'Kharif (Jun–Sep): Maize, Groundnut, Vegetables; Rabi (Oct–Mar): Coconut intercrops, Greens; Summer (Apr–May): Drip-irrigated Banana, Fodder',
    recommendedCrops: [
      'Coconut',
      'Banana',
      'Maize',
      'Groundnut',
      'Vegetables (Okra, Brinjal)',
      'Fodder'
    ],
    notes:
        'Adopt drip irrigation; intercrop in coconut gardens; mulching to conserve soil moisture.',
  ),
  '642002': AgriProfile(
    pin: '642002',
    area: 'Pollachi Rural, Coimbatore (TN)',
    soil: 'Sandy loam to loam',
    rainfall: 'Seasonal monsoons; ~750–900 mm',
    weatherNow: 'Warm; breezy afternoons; ~26–33°C',
    seasonalGuide:
        'Kharif: Pulses, Maize; Rabi: Vegetables, Greens; Summer: Banana (with drip), Fodder',
    recommendedCrops: ['Coconut', 'Banana', 'Pulses', 'Maize', 'Vegetables'],
    notes: 'Use trench composting; neem-based IPM for pests.',
  ),
  // Coimbatore city
  '641001': AgriProfile(
    pin: '641001',
    area: 'Coimbatore (TN)',
    soil: 'Red loam; some black cotton soil pockets',
    rainfall: 'Lower than coastal TN; ~600–700 mm',
    weatherNow: 'Hotter afternoons; ~28–35°C; dry winds likely',
    seasonalGuide:
        'Kharif: Millets, Maize; Rabi: Vegetables; Summer: Sorghum, Fodder with irrigation',
    recommendedCrops: ['Millets', 'Maize', 'Vegetables', 'Coconut (intercrop)'],
    notes: 'Rainwater harvesting recommended; windbreaks for saplings.',
  ),
  // Chennai (for variety demo)
  '600001': AgriProfile(
    pin: '600001',
    area: 'Chennai (TN)',
    soil: 'Coastal alluvium; saline-prone patches',
    rainfall: 'Heavier in NE monsoon; ~1100 mm',
    weatherNow: 'Humid and warm; ~28–34°C; sea breeze evenings',
    seasonalGuide:
        'Kharif: Paddy (if water available); Rabi: Vegetables, Greens; Summer: Okra, Brinjal (mulch + drip)',
    recommendedCrops: ['Paddy (water-permitting)', 'Okra', 'Brinjal', 'Greens'],
    notes: 'Use gypsum for salinity; raised beds in low-lying areas.',
  ),
  // Madurai
  '625001': AgriProfile(
    pin: '625001',
    area: 'Madurai (TN)',
    soil: 'Red loam; some black soil tracts',
    rainfall: 'Moderate; ~800–850 mm',
    weatherNow: 'Hot and dry; ~29–36°C; occasional gusts',
    seasonalGuide:
        'Kharif: Groundnut, Cotton; Rabi: Vegetables, Pulses; Summer: Sorghum/Fodder with drip',
    recommendedCrops: [
      'Groundnut',
      'Cotton',
      'Pulses',
      'Vegetables',
      'Sorghum'
    ],
    notes: 'Schedule irrigations early mornings; mulching reduces evap losses.',
  ),
};

AgriProfile? getAgriProfileByPin(String input) {
  final pinMatch = RegExp(r'\b\d{6}\b').firstMatch(input);
  if (pinMatch == null) return null;
  final pin = pinMatch.group(0)!;
  return kPinAgriDB[pin];
}

// ----------------------------- CHATBOT -----------------------------
class Message {
  String text;
  bool isUser;
  Message({required this.text, required this.isUser});
}

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Message> _messages = [];
  final TextEditingController _controller = TextEditingController();

  String? _currentPin;
  AgriProfile? _currentProfile;

  @override
  void initState() {
    super.initState();
    // Optional welcome
    _messages.add(Message(
      text:
          "Welcome! Enter a 6-digit PIN (e.g., 642001) or tap Set PIN to get pin-to-pin agriculture info for your area.",
      isUser: false,
    ));
  }

  void _handleSend(String input) {
    if (input.trim().isEmpty) return;

    setState(() {
      _messages.add(Message(text: input, isUser: true));
    });

    _controller.clear();

    Future.delayed(const Duration(milliseconds: 300), () {
      _getBotResponse(input);
    });
  }

  void _setPinFromInput(String input) {
    final profile = getAgriProfileByPin(input);
    if (profile != null) {
      setState(() {
        _currentPin = profile.pin;
        _currentProfile = profile;
        _messages.add(Message(
          isUser: false,
          text: _formatProfileCard(profile),
        ));
      });
    } else {
      setState(() {
        _messages.add(Message(
          isUser: false,
          text:
              "I couldn’t find agri data for that PIN. Try these: ${kPinAgriDB.keys.join(', ')}",
        ));
      });
    }
  }

  String _formatProfileCard(AgriProfile p) {
    final crops = p.recommendedCrops.join(', ');
    return "📌 PIN: ${p.pin}\n"
        "📍 Area: ${p.area}\n"
        "🪨 Soil: ${p.soil}\n"
        "🌧️ Rainfall: ${p.rainfall}\n"
        "🌦️ Weather: ${p.weatherNow}\n"
        "🗓️ Seasons: ${p.seasonalGuide}\n"
        "🌾 Recommended Crops: $crops\n"
        "📝 Notes: ${p.notes}";
  }

  void _getBotResponse(String input) {
    input = input.toLowerCase();

    // If input contains a 6-digit PIN, set profile and return
    if (RegExp(r'\b\d{6}\b').hasMatch(input) || input.contains('pin')) {
      _setPinFromInput(input);
      return;
    }

    String reply;

    if (input.contains("weather")) {
      if (_currentProfile != null) {
        reply = "📍 ${_currentProfile!.area} (PIN ${_currentProfile!.pin})\n"
            "🌦️ Weather now: ${_currentProfile!.weatherNow}\n"
            "Tip: Adjust irrigation based on wind and temperature to reduce evap losses.";
      } else {
        reply = "Set your PIN first to get local weather. Example: 642001";
      }
    } else if (input.contains("season") || input.contains("month")) {
      if (_currentProfile != null) {
        reply =
            "🗓️ Seasonal guide for ${_currentProfile!.area}:\n${_currentProfile!.seasonalGuide}";
      } else {
        reply = "Set your PIN to get a seasonal crop calendar (e.g., 642001).";
      }
    } else if (input.contains("soil")) {
      if (_currentProfile != null) {
        reply =
            "🪨 Soil in ${_currentProfile!.area}: ${_currentProfile!.soil}\n"
            "Do you want soil testing or improvement tips?";
      } else {
        reply = "Tell me your PIN to get soil details for your area.";
      }
    } else if (input.contains("crop") ||
        input.contains("plant") ||
        input.contains("recommend")) {
      if (_currentProfile != null) {
        reply =
            "🌾 Recommended crops for ${_currentProfile!.area}: ${_currentProfile!.recommendedCrops.join(', ')}.\n"
            "Want crop-wise fertilizer or pest guidance?";
      } else {
        reply =
            "Share your PIN (e.g., 642001) to get local crop recommendations.";
      }
    } else if (input.contains("fertilizer") || input.contains("manure")) {
      reply = "Fertilizer basics:\n"
          "- Use soil test results to plan NPK.\n"
          "- Apply organic manure/compost to build soil carbon.\n"
          "- Split nitrogen doses and prefer drip fertigation where possible.";
    } else if (input.contains("pest") || input.contains("disease")) {
      reply = "IPM tips:\n"
          "- Start with resistant varieties and clean seedlings.\n"
          "- Use neem oil/soap sprays for early-stage sucking pests.\n"
          "- Encourage beneficial insects; avoid broad-spectrum sprays early.";
    } else if (input.contains("hello") || input.contains("hi")) {
      reply =
          "Hi! Set your PIN (e.g., 642001) to get pin-to-pin agriculture details.";
    } else if (input.contains("irrigation")) {
      reply =
          "Prefer drip/sprinkler where feasible. Mulch to conserve moisture. Irrigate early morning or late evening.";
    } else if (input.contains("harvest")) {
      reply =
          "Harvest timing depends on crop maturity indices. We can go crop-by-crop if you tell me the crop.";
    } else if (input.contains("market") || input.contains("price")) {
      reply =
          "For local mandi prices, check government/market apps. Want general price trend tips for your crop?";
    } else {
      reply =
          "You can ask about weather, soil, seasonal crops, fertilizer, pests, or set a PIN (e.g., 642001).";
    }

    setState(() {
      _messages.add(Message(text: reply, isUser: false));
    });
  }

  Future<void> _showPinDialog() async {
    final pinCtrl = TextEditingController(text: _currentPin ?? '');
    await showDialog<void>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Set PIN Code'),
          content: TextField(
            controller: pinCtrl,
            keyboardType: TextInputType.number,
            maxLength: 6,
            decoration: const InputDecoration(
              hintText: 'Enter 6-digit PIN (e.g., 642001)',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final pin = pinCtrl.text.trim();
                Navigator.pop(context);
                _setPinFromInput(pin);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMessage(Message msg) {
    return Align(
      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        decoration: BoxDecoration(
          color: msg.isUser ? Colors.green[300] : Colors.grey[300],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(msg.text, style: const TextStyle(color: Colors.black)),
      ),
    );
  }

  Widget _buildQuickReplies() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ElevatedButton(
          onPressed: () => _handleSend("642001"),
          child: const Text("Set PIN 642001"),
        ),
        ElevatedButton(
          onPressed: () => _handleSend("Weather"),
          child: const Text("Weather"),
        ),
        ElevatedButton(
          onPressed: () => _handleSend("Seasonal crops"),
          child: const Text("Seasonal Crops"),
        ),
        ElevatedButton(
          onPressed: () => _handleSend("Soil info"),
          child: const Text("Soil"),
        ),
        ElevatedButton(
          onPressed: () => _handleSend("Fertilizer tips"),
          child: const Text("Fertilizer"),
        ),
        ElevatedButton(
          onPressed: () => _handleSend("Pest control"),
          child: const Text("Pests"),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final subtitle = _currentProfile == null
        ? "No PIN set"
        : "${_currentProfile!.area} • PIN ${_currentProfile!.pin}";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Agri ChatBot"),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(24),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              subtitle,
              style: const TextStyle(color: Colors.white70),
            ),
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Set PIN',
            icon: const Icon(Icons.location_pin),
            onPressed: _showPinDialog,
          ),
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (_, index) => _buildMessage(_messages[index]),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: _buildQuickReplies(),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration.collapsed(
                      hintText:
                          "Type a message or paste a PIN (e.g., 642001)...",
                    ),
                    onSubmitted: _handleSend,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.green),
                  onPressed: () => _handleSend(_controller.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
