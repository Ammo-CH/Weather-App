import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/provider/post_provider.dart';

class DisplayInfoCard extends ConsumerWidget {
  const DisplayInfoCard({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(searchCityProvider);
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),

      shrinkWrap: true,
      itemCount: provider.length,
      itemBuilder: (context, index) {
        final data = provider[index];
        final current = provider[index].current;
        final city = provider[index].location;
        final location = provider[index].location;
        return Card(
          elevation: 5,
          child: Dismissible(
            key: ValueKey(city),
            direction: DismissDirection.startToEnd,
            
            background: Container(color: Colors.red),
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    onPressed: () {
                      ref
                          .read(searchCityProvider.notifier)
                          .weatherSearch(city.name);
                      ScaffoldMessenger.of(context).clearSnackBars();
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text('Refreshed')));
                    },
                    icon: Icon(Icons.refresh_outlined),
                  ),
                ),
                Column(
                  children: [
                    SizedBox(height: 5),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.7,
                              child: Text(
                                '${location.name}, ${data.counter}',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22,
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                softWrap: false,
                              ),
                            ),
                            Text(
                              '${location.region}, ${location.country}',
                              style: TextStyle(
                                fontWeight: FontWeight.w200,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: 3),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Text('Temperature: ${current.temperature}°C'),
                            Text('Wind speed: ${current.windSpeed} km/h'),
                          ],
                        ),
                        Column(
                          children: [
                            Text('Humidity: ${current.humidity}%'),
                            Text('Clouds: ${current.clouds}%'),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
