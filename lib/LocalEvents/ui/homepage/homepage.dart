import 'package:coolapp/LocalEvents/styleGuide.dart';
import 'package:coolapp/LocalEvents/ui/app_state.dart';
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Row(
                      children: <Widget>[
                        Text('Local Event', style: fadedTextStyle),
                        Spacer(),
                        Icon(
                          Icons.person_outline,
                          color: Color(0x99FFFFFF),
                          size: 30,
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text("What's up", style: whiteHeadingTextStyle),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Consumer<AppState>(
                      builder: (context, appState, _) => SingleChildScrollView(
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
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
