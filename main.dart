import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:mime/mime.dart';
import 'feedback_suggestions_screen.dart';
import 'market_daily_data_entry_screen.dart';
import 'agro_news_screen.dart';
import 'schemes_screen.dart';
import 'marketing_boards_screen.dart';
import 'market_profile_screen.dart';
import 'market_insights_screen.dart';

// ------------------ BOTTOM NAVIGATION BAR ------------------
BottomAppBar buildBottomNavigationBar() {
  return BottomAppBar(
    shape: const CircularNotchedRectangle(),
    notchMargin: 8,
    color: Colors.green,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        IconButton(
          icon: const Icon(Icons.home, color: Colors.white),
          onPressed: () {
            print('Home button pressed');
          },
        ),
        const SizedBox(width: 40),
        IconButton(
          icon: const Icon(Icons.description, color: Colors.white),
          onPressed: () {
            Navigator.push(
              navigatorKey.currentContext!,
              MaterialPageRoute(builder: (context) => const AgroNewsScreen()),
            );
          },
        ),
      ],
    ),
  );
}

// ------------------ GLOBAL NAVIGATOR KEY ------------------
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// ------------------ MAIN ------------------
void main() {
  runApp(UzhavanApp());
}

class UzhavanApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Uzhavan',
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: HomeScreen(),
    );
  }
}

//----------------------HOME SCREEN-------------------
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedLanguage = 'English';
  String temperature = '';
  String city = 'Coimbatore';
  String weatherDescription = '';
  String iconCode = '';
  String highTemp = '';
  String lowTemp = '';

  final Map<String, Map<String, String>> localizedText = {
    'English': {
      'appTitle': 'Uzhavan',
      'marketPrices': 'Market Prices',
      'marketSubtitle': 'Get current crop prices',
      'agroNews': 'Agro News',
      'agroSubtitle': 'Latest agriculture updates',
      'diseaseRecognition': 'DISEASE\nRECOGNITION',
      'diseaseSubtitle': 'Upload or click a picture to get disease info',
      'schemes': 'Schemes & Subsidies',
      'schemesSubtitle': 'Government schemes for farmers',
      'high': 'H',
      'low': 'L',
    },
    'Hindi': {
      'appTitle': 'उझावन',
      'marketPrices': 'बाज़ार मूल्य',
      'marketSubtitle': 'वर्तमान फसल के भाव जानें',
      'agroNews': 'कृषि समाचार',
      'agroSubtitle': 'नवीनतम कृषि अपडेट',
      'diseaseRecognition': 'रोग\nपहचान',
      'diseaseSubtitle': 'बीमारी जानने के लिए फोटो अपलोड करें या क्लिक करें',
      'schemes': 'योजनाएं और सब्सिडी',
      'schemesSubtitle': 'किसानों के लिए सरकारी योजनाएं',
      'high': 'उच्च',
      'low': 'निम्न',
    },
  };

  final Map<String, String> weatherDescriptionsHindi = {
    'clear sky': 'साफ़ आसमान',
    'few clouds': 'कुछ बादल',
    'scattered clouds': 'बिखरे बादल',
    'broken clouds': 'टूटे बादल',
    'shower rain': 'बारिश की बौछार',
    'rain': 'बारिश',
    'thunderstorm': 'तूफ़ान',
    'snow': 'बर्फ़बारी',
    'mist': 'धुंध',
  };

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  Future<void> fetchWeather() async {
    const apiKey = 'ee43c2cc1e3dfd3236b755c7c1d338a0';
    const cityName = 'Coimbatore';
    final url =
        'https://api.openweathermap.org/data/2.5/weather?q=$cityName&units=metric&appid=$apiKey';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final main = data['main'];
        final weather = data['weather'][0];
        setState(() {
          city = data['name'];
          temperature = main['temp'].toStringAsFixed(0);
          highTemp = main['temp_max'].toStringAsFixed(0);
          lowTemp = main['temp_min'].toStringAsFixed(0);
          iconCode = weather['icon'];
          String desc = weather['description'];
          weatherDescription = selectedLanguage == 'Hindi'
              ? (weatherDescriptionsHindi[desc] ?? desc)
              : desc;
        });
      }
    } catch (e) {
      setState(() {
        temperature = 'N/A';
        weatherDescription = 'Unable to fetch';
      });
    }
  }

  void updateLanguage(String lang) {
    setState(() {
      selectedLanguage = lang;
      fetchWeather();
    });
  }

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  Widget buildWeatherCard() {
    final text = localizedText[selectedLanguage]!;
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.green[700],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$temperature°',
                style: const TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                city,
                style: const TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.w500),
              ),
              Text(
                '$weatherDescription  ${text['high']}:$highTemp°  ${text['low']}:$lowTemp°',
                style: const TextStyle(fontSize: 16, color: Colors.white70),
              ),
            ],
          ),
          if (iconCode.isNotEmpty)
            Image.network(
              'https://openweathermap.org/img/wn/$iconCode@2x.png',
              width: 80,
              height: 80,
            )
          else
            const Icon(Icons.wb_sunny, color: Colors.white, size: 80),
        ],
      ),
    );
  }

  Widget buildLanguageToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.green, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => updateLanguage('English'),
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: selectedLanguage == 'English'
                      ? Colors.green
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  'ENG',
                  style: TextStyle(
                    color: selectedLanguage == 'English'
                        ? Colors.white
                        : Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const Text("|",
                style:
                TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
            GestureDetector(
              onTap: () => updateLanguage('Hindi'),
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: selectedLanguage == 'Hindi'
                      ? Colors.green
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  'हिंदी',
                  style: TextStyle(
                    color: selectedLanguage == 'Hindi'
                        ? Colors.white
                        : Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildFeatureBox(String key, String subKey, IconData icon, Color color,
      {bool openMarketScreen = false,
        bool openDiseaseScreen = false,
        bool openAgroNewsScreen = false,
        bool openSchemesScreen = false,
        String? url}) {
    final text = localizedText[selectedLanguage]!;
    double boxSize = MediaQuery.of(context).size.width * 0.4;

    return GestureDetector(
      onTap: () {
        if (openMarketScreen) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MarketPricesScreen()),
          );
        } else if (openDiseaseScreen) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DiseaseRecognitionScreen()),
          );
        } else if (openAgroNewsScreen) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AgroNewsScreen()),
          );
        } else if (openSchemesScreen) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SchemesScreen()),
          );
        } else if (url != null) {
          _launchURL(url);
        }
      },
      child: Container(
        width: boxSize,
        height: boxSize,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 40),
            const SizedBox(height: 10),
            Text(
              text[key]!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87),
            ),
            const SizedBox(height: 5),
            Text(
              text[subKey]!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBottomNavigationBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 6.0,
      color: Colors.green,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          Icon(Icons.home, color: Colors.white),
          SizedBox(width: 48),
          Icon(Icons.settings, color: Colors.white),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = localizedText[selectedLanguage]!;

    return Scaffold(
      appBar: AppBar(
        title: Text(text['appTitle']!),
        backgroundColor: Colors.green,
        actions: [buildLanguageToggle()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            buildWeatherCard(),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildFeatureBox(
                    'marketPrices', 'marketSubtitle', Icons.currency_rupee,
                    Colors.yellow[600]!,
                    openMarketScreen: true),
                buildFeatureBox(
                    'agroNews', 'agroSubtitle', Icons.newspaper,
                    Colors.orange[600]!,
                    openAgroNewsScreen: true),
              ],
            ),
            const SizedBox(height: 25),
            buildFeatureBox('diseaseRecognition', 'diseaseSubtitle',
                Icons.local_florist, Colors.green[700]!,
                openDiseaseScreen: true),
            const SizedBox(height: 25),
            // ✅ Added Schemes and Subsidies section
            buildFeatureBox('schemes', 'schemesSubtitle', Icons.account_balance,
                Colors.teal[400]!,
                openSchemesScreen: true),
          ],
        ),
      ),
      bottomNavigationBar: buildBottomNavigationBar(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: () {
          print('FAB pressed');
        },
        child: const Icon(Icons.camera_alt, color: Colors.green),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
// ------------------ MARKET PRICES SCREEN ------------------

class MarketPricesScreen extends StatefulWidget {
  const MarketPricesScreen({super.key});

  @override
  State<MarketPricesScreen> createState() => _MarketPricesScreenState();
}

class _MarketPricesScreenState extends State<MarketPricesScreen> {
  double _fontSize = 16;

  void _increaseFont() => setState(() => _fontSize += 2);
  void _decreaseFont() => setState(() => _fontSize = (_fontSize > 10) ? _fontSize - 2 : _fontSize);
  void _resetFont() => setState(() => _fontSize = 16);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Market Prices'),
        backgroundColor: Colors.green[700],
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 🔹 Header with title and font control
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            decoration: const BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Market Prices Dashboard',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: _decreaseFont,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.green,
                        minimumSize: const Size(35, 35),
                      ),
                      child: const Text('A-'),
                    ),
                    const SizedBox(width: 6),
                    ElevatedButton(
                      onPressed: _resetFont,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.green,
                        minimumSize: const Size(35, 35),
                      ),
                      child: const Text('A'),
                    ),
                    const SizedBox(width: 6),
                    ElevatedButton(
                      onPressed: _increaseFont,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.green,
                        minimumSize: const Size(35, 35),
                      ),
                      child: const Text('A+'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 🔹 Image banner section
          Expanded(
            child: Image.asset(
              'assets/market.jpg',
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // 🔹 Action buttons
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // 🟩 Market Profile
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Market Profile Screen coming soon...')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      foregroundColor: Colors.white,
                      minimumSize: Size(240 * (_fontSize / 16), 50),
                    ),
                    child: Text('Market Profile', style: TextStyle(fontSize: _fontSize)),
                  ),
                  const SizedBox(height: 15),

                  // 🟦 Market Daily Data Entry
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Market Daily Data Entry Screen coming soon...')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      minimumSize: Size(240 * (_fontSize / 16), 50),
                    ),
                    child: Text('Market Daily Data Entry', style: TextStyle(fontSize: _fontSize)),
                  ),
                  const SizedBox(height: 15),

                  // 🟧 Feedback / Suggestions
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Feedback/Suggestions Screen coming soon...')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      minimumSize: Size(240 * (_fontSize / 16), 50),
                    ),
                    child: Text('Feedback / Suggestions', style: TextStyle(fontSize: _fontSize)),
                  ),
                  const SizedBox(height: 15),

                  // 🟪 Research Studies
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Research Studies Screen coming soon...')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                      minimumSize: Size(240 * (_fontSize / 16), 50),
                    ),
                    child: Text('Research Studies', style: TextStyle(fontSize: _fontSize)),
                  ),
                  const SizedBox(height: 15),

                  // 🟫 Commodities Profile
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Commodities Profile Screen coming soon...')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      minimumSize: Size(240 * (_fontSize / 16), 50),
                    ),
                    child: Text('Commodities Profile', style: TextStyle(fontSize: _fontSize)),
                  ),
                  const SizedBox(height: 15),

                  // 🟤 Marketing Boards
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MarketingBoardsScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      foregroundColor: Colors.white,
                      minimumSize: Size(240 * (_fontSize / 16), 50),
                    ),
                    child: Text('Marketing Boards', style: TextStyle(fontSize: _fontSize)),
                  ),
                  const SizedBox(height: 15),

                  // 🔵 Market Insights
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MarketInsightsScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      minimumSize: Size(240 * (_fontSize / 16), 50),
                    ),
                    child: Text('Market Insights', style: TextStyle(fontSize: _fontSize)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// ------------------ DISEASE RECOGNITION SCREEN ------------------
class DiseaseRecognitionScreen extends StatefulWidget {
  @override
  State<DiseaseRecognitionScreen> createState() => _DiseaseRecognitionScreenState();
}

class _DiseaseRecognitionScreenState extends State<DiseaseRecognitionScreen> {
  File? _image;
  final picker = ImagePicker();

  Future pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() => _image = File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Disease Recognition'), backgroundColor: Colors.green[700]),
      body: Column(
        children: [
          const SizedBox(height: 20),
          _image == null
              ? const Text('No image selected.')
              : Image.file(_image!, height: 200),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            icon: const Icon(Icons.photo),
            label: const Text('Pick from Gallery'),
            onPressed: () => pickImage(ImageSource.gallery),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700]),
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.camera_alt),
            label: const Text('Take a Picture'),
            onPressed: () => pickImage(ImageSource.camera),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700]),
          ),
        ],
      ),
    );
  }
}

// ------------------ RESEARCH STUDIES SCREEN ------------------
class ResearchStudiesScreen extends StatelessWidget {
  const ResearchStudiesScreen({super.key});

  final List<Map<String, String>> studies = const [
    {
      'title': 'Working of Livestock Exchange Markets in Rajasthan',
      'details': '''
🌾 *Market Profile & Highlights*
- DMI PURYAL | MARKET UPDATE
- Focused on *Livestock Trading & Marketing*
- Research-backed insights into livestock dynamics

📊 *Key Sections*
- MARKET PROFILE UPDATE
- MARKETING BOARS
- RESEARCH STUDIES
- FOOD OUTLOOK
- RELATED LINKS
- WHOLESALE MARKETS
- SMS REGISTRATION
- PERFORMANCE MONITORING
- FAQ
- FEEDBACK & SUGGESTIONS
- SUMMARY

💡 *Overview*
The livestock sector is a *vital component* of India's agriculture economy. It contributes significantly to employment, income generation, and foreign exchange through dairy, meat, and allied products. 

🚜 *Role in Farming*
Despite mechanization, *bullocks and buffaloes remain crucial* for draught power, organic manure, and fuel, supporting small and marginal landholders.

🏛 *Government Initiatives*
- Establishment of regulated markets & market yards
- Improved infrastructure for efficient trading
- Policies to encourage export potential in livestock products

📈 *Market Insights*
- India possesses *enormous cattle wealth*, yet export potential is underutilized.
- Export includes *live animals, milk, meat, eggs, and by-products*.
- WTO & GATT agreements open avenues for India to *expand international trade*.

✨ *Catchy Highlights*
- Fast-growing *dairy industry*, milk production tripled in recent decades
- Strategic importance in *livelihood generation*
- Focused research to *modernize livestock trading*
- Opportunity to *integrate technology for better market efficiency*
'''
    },
    {
      'title': 'Post Harvest Management of Mushrooms with Special reference to Himachal',
      'details': '''
🍄 *Overview*
Effective post-harvest management of mushrooms ensures *longer shelf life, reduced losses, and better market prices*.

📊 *Key Strategies*
- Temperature-controlled storage
- Proper packaging and transport
- Hygiene & quality checks

💡 *Catchy Insights*
- Reduces 20–30% post-harvest losses
- Improves farmer income
- Supports agro-industrial growth

📈 *Impact*
- Encourages *sustainable mushroom farming*
- Increases *profitability for small-scale farmers*
- Enables *better access to national and international markets*
'''
    },
    {
      'title': 'Abstract Of Report on Marketable Surplus and Post Harvest Losses of Foodgrains in India',
      'details': '''
🌾 *Highlights*
- Analyzes production & marketable surplus of major foodgrains.
- Evaluates *post-harvest losses and storage challenges*.
- Provides *policy recommendations* for better foodgrain management.

💡 *Key Takeaways*
- Improves *farmer awareness of losses*
- Highlights *critical points in supply chain*
- Suggests *modern storage and transport solutions*
'''
    },
    {
      'title': 'Marketable Surplus and Post Harvest Losses of Jowar in India 2002',
      'details': '''
📊 *Study Focus*
- Examines *Jowar production, marketable surplus, and post-harvest losses*.
- Assesses *storage and processing efficiency*.

💡 *Catchy Highlights*
- Loss reduction through *better drying and storage techniques*
- Enables *farmers to maximize profits*
- Policy guidance for *state-level interventions*
'''
    },
    {
      'title': 'Estimation of Marketable Surplus and Post Harvest Losses of Foodgrains in India',
      'details': '''
🌾 *Overview*
- Provides *comprehensive overview* of foodgrain production and supply chain.
- Evaluates *post-harvest losses* and marketable surplus.

📈 *Recommendations*
- Adoption of *modern storage technologies*
- Improved *transportation and marketing networks*
- Farmer training for *efficient post-harvest management*
'''
    },
    {
      'title': 'Marketable Surplus and Post Harvest Losses of Ragi in India 2002',
      'details': '''
🍚 *Study Insights*
- Focused on *Ragi (finger millet)* production, losses, and market trends.
- Highlights *storage and handling practices* for reducing losses.

💡 *Key Points*
- Provides *farmer guidance for yield preservation*
- Suggests *state-level strategies* for better market access
- Supports *research for future crop management*
'''
    },
    {
      'title': 'Marketable Surplus and Post Harvest Losses of Green Gram (Moong) in India 2002',
      'details': '''
🌱 *Focus Area*
- Analysis of *Moong crop production and losses*.
- Key strategies to *minimize wastage and improve farmer income*.

📈 *Recommendations*
- Use *modern packaging and storage*
- Provide *training for farmers*
- Enable *better market connectivity*
'''
    },
    {
      'title': 'Marketable Surplus and Post Harvest Losses of Red Gram in India 2002',
      'details': '''
🌾 *Key Insights*
- Detailed study on *Red Gram production, surplus, and losses*.
- Includes *policy recommendations and market strategies*.

💡 *Catchy Highlights*
- Enhances *awareness of post-harvest management*
- Encourages *adoption of modern storage facilities*
- Supports *improved market planning*
'''
    },
    {
      'title': 'Marketable Surplus and Post Harvest Losses of Paddy in India 2002 (Hindi)',
      'details': '''
🌾 *Focus*
- Analyzes *Paddy production and post-harvest challenges*.
- Key recommendations to *reduce losses and improve farmer profit*.

📈 *Catchy Highlights*
- Encourages *modern drying & storage techniques*
- Improves *supply chain efficiency*
- Promotes *farmer income growth*
'''
    },
    {
      'title': 'Production and Marketing of Coconut in India',
      'details': '''
🥥 *Study Focus*
- Covers *Coconut production, marketing channels, and pricing*.
- Evaluates *export potential and domestic consumption*.

💡 *Key Points*
- Supports *sustainable cultivation*
- Provides *marketing strategy insights*
- Enhances *value chain efficiency*
'''
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Research Studies'),
        backgroundColor: Colors.green[700],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: studies.length,
        itemBuilder: (context, index) {
          final study = studies[index];
          return Card(
            color: Colors.green[50],
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              title: Text(
                study['title']!,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black87),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResearchDetailScreen(
                      title: study['title']!,
                      details: study['details']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class ResearchDetailScreen extends StatelessWidget {
  final String title;
  final String details;

  const ResearchDetailScreen({
    super.key,
    required this.title,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.green[700],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Text(
          details,
          style: const TextStyle(fontSize: 16, height: 1.5),
        ),
      ),
    );
  }
}



class CommoditiesProfileScreen extends StatelessWidget {
  const CommoditiesProfileScreen({super.key});

  final List<Map<String, String>> commodities = const [
    {
      'name': 'Tomato',
      'details': 'Tomatoes are a widely cultivated vegetable. Price varies seasonally and regionally. Major markets: Coimbatore, Chennai, Mumbai.',
    },
    {
      'name': 'Potato',
      'details': 'Potatoes are a staple crop. Proper storage is important to prevent losses. Major markets: Delhi, Bangalore, Kolkata.',
    },
    {
      'name': 'Onion',
      'details': 'Onions are highly price-volatile. Prices depend on seasonal supply and demand. Major markets: Pune, Nashik, Bangalore.',
    },
    {
      'name': 'Rice',
      'details': 'Rice is the main staple cereal crop. Prices depend on variety, quality, and season. Major markets: Punjab, West Bengal, Tamil Nadu.',
    },
    {
      'name': 'Wheat',
      'details': 'Wheat is a key cereal crop. Prices fluctuate based on harvest output and storage. Major markets: Haryana, Punjab, Rajasthan.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Commodities Profile'),
        backgroundColor: Colors.green[700],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: commodities.length,
        itemBuilder: (context, index) {
          final commodity = commodities[index];
          return Card(
            color: Colors.teal[50],
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              title: Text(
                commodity['name']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CommodityDetailScreen(
                      name: commodity['name']!,
                      details: commodity['details']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class CommodityDetailScreen extends StatelessWidget {
  final String name;
  final String details;

  const CommodityDetailScreen({
    super.key,
    required this.name,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.green[700],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Text(
          details,
          style: const TextStyle(fontSize: 16, height: 1.5),
        ),
      ),
    );
  }
}