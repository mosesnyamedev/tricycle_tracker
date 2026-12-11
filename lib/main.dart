import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tricycle Tracker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _amountController = TextEditingController();
  double todayIncome = 0.0;
  int trips = 0;
  List<Trip> allTrips = [];
  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('savedIncome', todayIncome);
    await prefs.setInt('savedTrips', trips);
    await prefs.setString(
      'savedDate',
      DateTime.now().toString().substring(0, 10),
    );

    // Translate every Trip into a String
    List<String> tripsAsStrings = allTrips
        .map((trip) => jsonEncode(trip.toJson()))
        .toList();
    await prefs.setStringList('savedTripsList', tripsAsStrings);
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    // Get today's date and the saved date
    String todayDate = DateTime.now().toString().substring(0, 10);
    String? savedDate = prefs.getString('savedDate');

    setState(() {
      // IF it's a new day (or the app was never opened), start fresh!
      if (savedDate == null || savedDate != todayDate) {
        todayIncome = 0.0;
        trips = 0;
        allTrips.clear();
        saveData(); // Save the fresh reset so it's ready for today
      }
      // OTHERWISE, load the saved data like normal
      else {
        todayIncome = prefs.getDouble('savedIncome') ?? 0.0;
        trips = prefs.getInt('savedTrips') ?? 0;

        List<String>? savedStrings = prefs.getStringList('savedTripsList');
        if (savedStrings != null) {
          allTrips = savedStrings
              .map((string) => Trip.fromJson(jsonDecode(string)))
              .toList();
        }
      }
    });
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void addTrip() {
    String text = _amountController.text;
    double? amount = double.tryParse(text);
    if (amount != null && amount > 0) {
      setState(() {
        todayIncome += amount;
        trips += 1;

        // Create a new Trip object and add it to the list
        allTrips.add(Trip(amount, DateTime.now()));

        _amountController.clear();
      });
      saveData(); // We will have to fix this next, it will break!
    }
  }

  String getCurrentDate() {
    final now = DateTime.now();
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final monthName = months[now.month - 1];
    return '${now.day} $monthName ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // <--- ADD IT HERE
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('Tricycle Tracker', style: TextStyle(fontSize: 20)),
            Text(
              getCurrentDate(),
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.green),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  // Pass 'allTrips' into the HistoryScreen here!
                  builder: (context) => HistoryScreen(trips: allTrips),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              setState(() {
                todayIncome = 0.0;
                trips = 0;
                allTrips.clear();
              });
              saveData();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // ==========================================
          // TOP SECTION: Fixed (Does not scroll)
          // ==========================================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Enter Fare (GHs)',
                prefixIcon: const Icon(
                  Icons.money,
                  color: Colors.green,
                ), // The new money icon
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          // QUICK ADD BUTTONS
         
                        Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade100,
                  foregroundColor: Colors.green.shade900,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  setState(() {
                    todayIncome += 2.50;
                    trips += 1;
                    allTrips.add(Trip(2.50, DateTime.now()));
                  });
                  saveData();
                },
                child: const Text('+ 2.50', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade100,
                  foregroundColor: Colors.green.shade900,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  setState(() {
                    todayIncome += 3.50;
                    trips += 1;
                    allTrips.add(Trip(3.50, DateTime.now()));
                  });
                  saveData();
                },
                child: const Text('+ 3.50', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade100,
                  foregroundColor: Colors.green.shade900,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  setState(() {
                    todayIncome += 5.50;
                    trips += 1;
                    allTrips.add(Trip(5.50, DateTime.now()));
                  });
                  saveData();
                },
                child: const Text('+ 5.50', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Card(
              elevation: 4, // The shadow
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        const Text(
                          'Today',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        Text(
                          'GHS ${todayIncome.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),

                    Column(
                      children: [
                        const Text(
                          'Total Trips',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        Text(
                          '$trips',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Divider(), // Adds a nice thin line between the totals and the list
          // ==========================================
          // BOTTOM SECTION: Scrollable (The List)
          // ==========================================
          Expanded(
            child: ListView.builder(
              itemCount: allTrips.length,
              itemBuilder: (context, i) {
                return TripCard(
                  trip: allTrips[i], // Pass the whole object now
                  onDelete: () {
                    setState(() {
                      todayIncome -= allTrips[i].amount; // Notice the .amount
                      trips -= 1;
                      allTrips.removeAt(i);
                    });
                    saveData();
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addTrip,
        tooltip: 'Add trip',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class HistoryScreen extends StatelessWidget {
  final List<Trip> trips; // 1. Create a variable to hold the data

  // 2. Require the data when the screen is created
  const HistoryScreen({super.key, required this.trips});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        backgroundColor: Colors.green,
      ),
      // 3. Display the data to prove it worked!
      body: trips.isEmpty
          ? const Center(child: Text('No trips recorded yet.'))
          : ListView.builder(
              itemCount: trips.length,
              itemBuilder: (context, index) {
                // Get the specific trip for this row
                final trip = trips[index];

                return ListTile(
                  leading: const Icon(Icons.receipt_long, color: Colors.blue),
                  title: Text(
                    'GHS ${trip.amount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  subtitle: Text(
                    'Recorded at: ${TimeOfDay.fromDateTime(trip.time).format(context)}',
                  ),
                );
              },
            ),
      backgroundColor: Colors.grey[100], // A very light grey
    );
  }
}

class TripCard extends StatelessWidget {
  final Trip trip;
  final VoidCallback onDelete;

  const TripCard({super.key, required this.trip, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 5),
      child: ListTile(
        leading: const Icon(Icons.directions_car, color: Colors.green),
        // UPDATE THIS SECTION
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'GHS ${trip.amount.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            // This is a built-in Flutter way to show Time!
            Text(
              TimeOfDay.fromDateTime(trip.time).format(context),
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.close, color: Colors.red, size: 20),
          onPressed: onDelete,
        ),
      ),
    );
  }
}

class Trip {
  final double amount;
  final DateTime time;

  Trip(this.amount, this.time);

  // Turn the object into a Map
  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'time': time.toIso8601String(), // Converts DateTime to a String
    };
  }

  // Rebuild the object from a Map
  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(json['amount'], DateTime.parse(json['time']));
  }
}
