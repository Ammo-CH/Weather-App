import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/provider/post_provider.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _mycontroller = TextEditingController();

  @override
  void dispose() {
    _mycontroller.dispose();
    super.dispose();
  }

  Future<void> _enter(WidgetRef ref) async {
    final city = _mycontroller.text.trim();

    if (city.isEmpty) return;
    final response =await ref.watch(searchCityProvider.notifier).weatherSearch(city);
  }

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();

    return Container(
      margin: EdgeInsets.only(left: 12, right: 12),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            SizedBox(height: 25),
            TextFormField(
              controller: _mycontroller,

              decoration: InputDecoration(
                labelText: 'City Name',
                labelStyle: TextStyle(
                  color: const Color.fromARGB(111, 255, 255, 255),
                ),

                suffixIcon: IconButton(
                  onPressed: () => _enter(ref),
                  icon: Icon(Icons.search, color: Colors.white),
                ),
              ),

              onFieldSubmitted: (value) => _enter(ref),

              validator: (value) {
                if (value == null || value.isEmpty) {
                  ScaffoldMessenger.of(context).clearSnackBars();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Please Enter a city first')),
                  );
                  return 'Please Enter a city';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }
}