import 'package:coolapp/LocalEvents/model/event.dart';
import 'package:coolapp/LocalEvents/styleGuide.dart';
import 'package:coolapp/LocalEvents/ui/app_state.dart';
import 'package:coolapp/LocalEvents/ui/event_details/event_details_page.dart';
import 'package:coolapp/LocalEvents/ui/homepage/EventWidget.dart';
import 'package:coolapp/LocalEvents/ui/homepage/categoryWidget.dart';
import 'package:coolapp/LocalEvents/ui/homepage/homepage_background.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:coolapp/LocalEvents/model/category.dart';

class HomepageLocalEventScreen extends StatelessWidget {
  const HomepageLocalEventScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ChangeNotifierProvider(
        create: (_) => AppState(),
        child: Stack(
          children: <Widget>[
            HomepageBackgroundScreen(
              screenHeight: MediaQuery.of(context).size.height,
            ),

            SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    // Header
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Row(
                        children: <Widget>[
                          Text('Local Event', style: fadedTextStyle),

                          const Spacer(),

                          const Icon(
                            Icons.person_outline,
                            color: Color(0x99FFFFFF),
                            size: 30,
                          ),
                        ],
                      ),
                    ),

                    // What's up
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text("What's up", style: whiteHeadingTextStyle),
                    ),

                    // Categories
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Consumer<AppState>(
                        builder: (context, appState, _) {
                          return SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: <Widget>[
                                for (final category in categories)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 16),
                                    child: CategoryWidget(category: category),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    // Events
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Consumer<AppState>(
                        builder: (context, appState, _) {
                          final filteredEvents = events.where(
                            (e) => e.categoryIds.contains(
                              appState.selectedCategoryId,
                            ),
                          );

                          return Column(
                            children: <Widget>[
                              for (final event in filteredEvents)
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            EventDetailsPage(event: event),
                                      ),
                                    );
                                  },
                                  child: Eventwidget(event: event),
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
