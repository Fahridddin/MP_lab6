// lab6.dart
// Fahriddin Hayitov
// Lab 6 - Managing State in Flutter

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// ============================================================================
/// 1. Understanding the Concept of State in Flutter
/// ============================================================================

/// Task 1 (given in PDF: Static vs Interactive profile cards)
/*
class StaticProfileCard extends StatelessWidget {
  const StaticProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text('John Doe'),
        subtitle: Text('john.doe@email.com'),
      ),
    );
  }
}

class InteractiveProfileCard extends StatefulWidget {
  const InteractiveProfileCard({super.key});

  @override
  State<InteractiveProfileCard> createState() =>
      _InteractiveProfileCardState();
}

class _InteractiveProfileCardState extends State<InteractiveProfileCard> {
  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text('Jane Smith'),
        subtitle: Text('jane.smith@email.com'),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            StaticProfileCard(),
            SizedBox(height: 16),
            InteractiveProfileCard(),
          ],
        ),
      ),
    ),
  ));
}
*/

/// Task 2 (Easy): ProductCard – Stateless, receives productName and price.
/*
class ProductCard extends StatelessWidget {
  final String productName;
  final double price;

  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: ListTile(
        leading: const Icon(Icons.shopping_bag),
        title: Text(productName),
        subtitle: Text('Price: \$${price.toStringAsFixed(2)}'),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text('ProductCard Demo')),
      body: Center(
        child: ProductCard(
          productName: 'Wireless Mouse',
          price: 19.99,
        ),
      ),
    ),
  ));
}
*/

/// Task 3 (Easy): Non-interactive LikeButton – Stateful with _isLiked, icon only.
/*
class LikeButton extends StatefulWidget {
  const LikeButton({super.key});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Icon(
      _isLiked ? Icons.favorite : Icons.favorite_border,
      color: _isLiked ? Colors.red : Colors.grey,
      size: 40,
    );
  }
}

void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      body: Center(child: LikeButton()),
    ),
  ));
}
*/

/// Task 4 (Medium): Interactive LikeButton – toggles _isLiked with setState.
/*
class LikeButton extends StatefulWidget {
  const LikeButton({super.key});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool _isLiked = false;

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _toggleLike,
      icon: Icon(
        _isLiked ? Icons.favorite : Icons.favorite_border,
        color: _isLiked ? Colors.red : Colors.grey,
        size: 40,
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      body: Center(child: LikeButton()),
    ),
  ));
}
*/

/// Task 5 (Medium): TextFormField + _userName state updated with onChanged.
/*
class UserNameForm extends StatefulWidget {
  const UserNameForm({super.key});

  @override
  State<UserNameForm> createState() => _UserNameFormState();
}

class _UserNameFormState extends State<UserNameForm> {
  String _userName = '';

  void _onNameChanged(String value) {
    setState(() {
      _userName = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Enter your name',
              border: OutlineInputBorder(),
            ),
            onChanged: _onNameChanged,
          ),
          const SizedBox(height: 16),
          Text(
            'Hello, $_userName',
            style: const TextStyle(fontSize: 20),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text('User Name Form')),
      body: Center(child: UserNameForm()),
    ),
  ));
}
*/

/// ============================================================================
/// 2. Utilizing setState for Simple State Management
/// ============================================================================

/// Task 1 (Solution Included): Counter with FAB to increment.
/*
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('setState Counter')),
      body: Center(
        child: Text(
          'Count: $_counter',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        child: const Icon(Icons.add),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(home: CounterPage()));
}
*/

/// Task 2 (Easy): Add decrement FAB & use Row for FABs.
/*
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() => _counter++);
  }

  void _decrementCounter() {
    setState(() => _counter--);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Increment & Decrement')),
      body: Center(
        child: Text(
          'Count: $_counter',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'decrement',
            onPressed: _decrementCounter,
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 16),
          FloatingActionButton(
            heroTag: 'increment',
            onPressed: _incrementCounter,
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(home: CounterPage()));
}
*/

/// Task 3 (Easy): Toggle visibility of Text with bool _isVisible.
/*
class VisibilityDemo extends StatefulWidget {
  const VisibilityDemo({super.key});

  @override
  State<VisibilityDemo> createState() => _VisibilityDemoState();
}

class _VisibilityDemoState extends State<VisibilityDemo> {
  bool _isVisible = true;

  void _toggle() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Visibility Demo')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_isVisible)
              const Text(
                'Now you see me!',
                style: TextStyle(fontSize: 24),
              ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _toggle,
              child: Text(_isVisible ? 'Hide' : 'Show'),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(home: VisibilityDemo()));
}
*/

/// Task 4 (Medium): List of items with TextField + Button, ListView.builder.
/*
class ItemListPage extends StatefulWidget {
  const ItemListPage({super.key});

  @override
  State<ItemListPage> createState() => _ItemListPageState();
}

class _ItemListPageState extends State<ItemListPage> {
  final List<String> _items = [];
  final TextEditingController _controller = TextEditingController();

  void _addItem() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _items.add(text);
      _controller.clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Item List')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Enter item',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addItem,
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(_items[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(home: ItemListPage()));
}
*/

/// Task 5 (Medium): Color Box with buttons Red/Green/Blue.
/*
class ColorBoxPage extends StatefulWidget {
  const ColorBoxPage({super.key});

  @override
  State<ColorBoxPage> createState() => _ColorBoxPageState();
}

class _ColorBoxPageState extends State<ColorBoxPage> {
  Color _boxColor = Colors.grey;

  void _changeColor(Color color) {
    setState(() => _boxColor = color);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Color Box')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            color: _boxColor,
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => _changeColor(Colors.red),
                child: const Text('Red'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () => _changeColor(Colors.green),
                child: const Text('Green'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () => _changeColor(Colors.blue),
                child: const Text('Blue'),
              ),
            ],
          )
        ],
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(home: ColorBoxPage()));
}
*/

/// ============================================================================
/// 3. Lifting State Up (only ONE task required; others optional)
/// ============================================================================

/// Task 1 (Solution Included): SwitchManager + InteractiveSwitch (already in PDF).

/*
class SwitchManager extends StatefulWidget {
  const SwitchManager({super.key});

  @override
  State<SwitchManager> createState() => _SwitchManagerState();
}

class _SwitchManagerState extends State<SwitchManager> {
  bool _isActive = false;

  void _handleSwitchChanged(bool newValue) {
    setState(() {
      _isActive = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('The Switch is: ${_isActive ? "ON" : "OFF"}'),
        InteractiveSwitch(
          isActive: _isActive,
          onChanged: _handleSwitchChanged,
        ),
      ],
    );
  }
}

class InteractiveSwitch extends StatelessWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const InteractiveSwitch({
    super.key,
    required this.isActive,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: isActive,
      onChanged: onChanged,
    );
  }
}

void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      body: Center(child: SwitchManager()),
    ),
  ));
}
*/

/// Task 2 (Easy): Parent with String _name, child Greeting that says "Hello, _name".
/*
class NameParent extends StatefulWidget {
  const NameParent({super.key});

  @override
  State<NameParent> createState() => _NameParentState();
}

class _NameParentState extends State<NameParent> {
  String _name = 'Guest';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Greeting(name: _name),
    );
  }
}

class Greeting extends StatelessWidget {
  final String name;

  const Greeting({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Hello, $name',
      style: const TextStyle(fontSize: 24),
    );
  }
}

void main() {
  runApp(const MaterialApp(home: Scaffold(body: NameParent())));
}
*/

/// Task 3 (Medium): TemperatureConverter with CelsiusInput + FahrenheitDisplay.
/*
class TemperatureConverter extends StatefulWidget {
  const TemperatureConverter({super.key});

  @override
  State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  double _celsius = 0.0;

  void _updateCelsius(String value) {
    setState(() {
      _celsius = double.tryParse(value) ?? 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Temperature Converter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CelsiusInput(onChanged: _updateCelsius),
            const SizedBox(height: 16),
            FahrenheitDisplay(celsius: _celsius),
          ],
        ),
      ),
    );
  }
}

class CelsiusInput extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const CelsiusInput({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Celsius',
      ),
      keyboardType: TextInputType.number,
      onChanged: onChanged,
    );
  }
}

class FahrenheitDisplay extends StatelessWidget {
  final double celsius;

  const FahrenheitDisplay({super.key, required this.celsius});

  @override
  Widget build(BuildContext context) {
    final fahrenheit = celsius * 9 / 5 + 32;
    return Text(
      'Fahrenheit: ${fahrenheit.toStringAsFixed(1)}',
      style: const TextStyle(fontSize: 20),
    );
  }
}

void main() {
  runApp(const MaterialApp(home: TemperatureConverter()));
}
*/

/// Task 4 (Medium): Survey slider + text message.
/*
class SatisfactionSurvey extends StatefulWidget {
  const SatisfactionSurvey({super.key});

  @override
  State<SatisfactionSurvey> createState() => _SatisfactionSurveyState();
}

class _SatisfactionSurveyState extends State<SatisfactionSurvey> {
  double _satisfaction = 5.0;

  String get _message {
    if (_satisfaction < 3) return 'Awful';
    if (_satisfaction < 7) return 'Okay';
    return 'Great!';
  }

  void _onChanged(double value) {
    setState(() => _satisfaction = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Satisfaction Survey')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Slider(
              min: 0,
              max: 10,
              divisions: 10,
              value: _satisfaction,
              label: _satisfaction.toStringAsFixed(1),
              onChanged: _onChanged,
            ),
            const SizedBox(height: 16),
            Text(
              'Score: ${_satisfaction.toStringAsFixed(1)} – $_message',
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(home: SatisfactionSurvey()));
}
*/

/// Task 5 (Medium): Prop drilling Grandparent → Parent → Child.
/*
class Grandparent extends StatefulWidget {
  const Grandparent({super.key});

  @override
  State<Grandparent> createState() => _GrandparentState();
}

class _GrandparentState extends State<Grandparent> {
  int _counter = 0;

  void _increment() {
    setState(() => _counter++);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prop Drilling Counter')),
      body: Center(
        child: Parent(
          counter: _counter,
          onIncrement: _increment,
        ),
      ),
    );
  }
}

class Parent extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;

  const Parent({
    super.key,
    required this.counter,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Child(
      counter: counter,
      onIncrement: onIncrement,
    );
  }
}

class Child extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;

  const Child({
    super.key,
    required this.counter,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Count: $counter',
          style: const TextStyle(fontSize: 24),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: onIncrement,
          child: const Text('Increment'),
        ),
      ],
    );
  }
}

void main() {
  runApp(const MaterialApp(home: Grandparent()));
}
*/

/// ============================================================================
/// 4. Advanced State Management with Provider
/// ============================================================================

/// Task 1 (Solution Included): CounterModel + CounterScreen.
/*
class CounterModel extends ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }
}

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provider Counter')),
      body: Center(
        child: Consumer<CounterModel>(
          builder: (context, counter, child) => Text(
            'Count: ${counter.count}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<CounterModel>().increment();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CounterModel(),
      child: const MaterialApp(home: CounterScreen()),
    ),
  );
}
*/

/// Task 2 (Easy): UserModel with _username, button changes to "Admin".
/*
class UserModel extends ChangeNotifier {
  String _username = 'Guest';

  String get username => _username;

  void promoteToAdmin() {
    _username = 'Admin';
    notifyListeners();
  }
}

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('User Provider Demo')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Username: ${user.username}',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.read<UserModel>().promoteToAdmin(),
              child: const Text('Make Admin'),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => UserModel(),
      child: const MaterialApp(home: UserScreen()),
    ),
  );
}
*/

/// Task 3 (Easy): Extend CounterModel with decrement() & reset().
/*
class CounterModel extends ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }
}

class ExtendedCounterScreen extends StatelessWidget {
  const ExtendedCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Extended Counter')),
      body: Center(
        child: Text(
          'Count: ${counter.count}',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'decrement',
            onPressed: context.read<CounterModel>().decrement,
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 8),
          FloatingActionButton(
            heroTag: 'reset',
            onPressed: context.read<CounterModel>().reset,
            child: const Icon(Icons.refresh),
          ),
          const SizedBox(width: 8),
          FloatingActionButton(
            heroTag: 'increment',
            onPressed: context.read<CounterModel>().increment,
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CounterModel(),
      child: const MaterialApp(home: ExtendedCounterScreen()),
    ),
  );
}
*/

/// Task 4 (Medium): ThemeModel for light/dark theme switching.
/*
class ThemeModel extends ChangeNotifier {
  bool isDarkMode = false;

  ThemeData get currentTheme =>
      isDarkMode ? ThemeData.dark() : ThemeData.light();

  void toggleTheme(bool value) {
    isDarkMode = value;
    notifyListeners();
  }
}

class ThemeSwitcherApp extends StatelessWidget {
  const ThemeSwitcherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (context, themeModel, child) {
        return MaterialApp(
          theme: themeModel.currentTheme,
          home: Scaffold(
            appBar: AppBar(title: const Text('Theme Switcher')),
            body: Center(
              child: SwitchListTile(
                title: const Text('Dark Mode'),
                value: themeModel.isDarkMode,
                onChanged: themeModel.toggleTheme,
              ),
            ),
          ),
        );
      },
    );
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeModel(),
      child: const ThemeSwitcherApp(),
    ),
  );
}
*/

/// Task 5 (Medium): TodoListModel with addTask/removeTask UI.
/*
class TodoListModel extends ChangeNotifier {
  final List<String> _tasks = [];

  List<String> get tasks => List.unmodifiable(_tasks);

  void addTask(String task) {
    if (task.isEmpty) return;
    _tasks.add(task);
    notifyListeners();
  }

  void removeTask(int index) {
    if (index < 0 || index >= _tasks.length) return;
    _tasks.removeAt(index);
    notifyListeners();
  }
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ChangeNotifierProvider(
        create: (_) => TodoListModel(),
        child: const TodoScreen(),
      ),
    );
  }
}

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final TextEditingController _controller = TextEditingController();

  void _addTask(BuildContext context) {
    context.read<TodoListModel>().addTask(_controller.text.trim());
    _controller.clear();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<TodoListModel>().tasks;

    return Scaffold(
      appBar: AppBar(title: const Text('Todo List (Provider)')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'New Task',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _addTask(context),
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(tasks[index]),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () =>
                      context.read<TodoListModel>().removeTask(index),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(const TodoApp());
}
*/

/// ============================================================================
/// 5. Optional Section: Practical Scenarios & Refactoring (all optional)
/// ============================================================================

/// Example: Async model with isLoading + data.
/*
class AsyncModel extends ChangeNotifier {
  bool isLoading = false;
  String data = '';

  Future<void> fetchData() async {
    isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    data = 'Fetched user data!';
    isLoading = false;
    notifyListeners();
  }
}

class AsyncScreen extends StatelessWidget {
  const AsyncScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<AsyncModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Async Provider Example')),
      body: Center(
        child: model.isLoading
            ? const CircularProgressIndicator()
            : Text(
                model.data.isEmpty ? 'Press the button to load data' : model.data,
                style: const TextStyle(fontSize: 18),
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<AsyncModel>().fetchData(),
        child: const Icon(Icons.download),
      ),
    );
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AsyncModel(),
      child: const MaterialApp(home: AsyncScreen()),
    ),
  );
}
*/

/// ============================================================================
/// Dummy main – keeps file compilable. Uncomment the main() of the task
/// you want to run and comment this one.
/// ============================================================================

void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      body: Center(
        child: Text(
          'Lab 6 state-management solutions are in comments in this file.\n'
          'Uncomment the task you want to run.',
          textAlign: TextAlign.center,
        ),
      ),
    ),
  ));
}