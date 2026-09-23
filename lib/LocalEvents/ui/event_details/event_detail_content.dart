import 'package:coolapp/LocalEvents/model/event.dart';
import 'package:coolapp/LocalEvents/model/guest.dart';
import 'package:coolapp/LocalEvents/styleGuide.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventDetailContent extends StatelessWidget {
  const EventDetailContent({super.key});

  @override
  Widget build(BuildContext context) {
    final event = Provider.of<Event>(context);

    final screenWidth = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Back button
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 16),
            child: IconButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
            ),
          ),

          const SizedBox(height: 50),

          // Event title
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.2),
            child: Text(event.title, style: eventWhiteTitleTextStyle),
          ),

          const SizedBox(height: 10),

          // Location
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.24),
            child: FittedBox(
              child: Row(
                children: <Widget>[
                  Text(
                    "-",
                    style: eventWhiteTitleTextStyle.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Icon(Icons.location_on, color: Colors.white, size: 15),
                  const SizedBox(width: 5),
                  Text(
                    event.location,
                    style: eventLocationTextStyle.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 80),

          // Guests
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text("Guest", style: guestTextStyle),
          ),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: <Widget>[
                for (final guest in guests)
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: ClipOval(
                      child: Image.network(
                        guest.imagePath,
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Punch line
          Padding(
            padding: const EdgeInsets.all(16),
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(text: event.punchLine1, style: punchLine1TextStyle),
                  TextSpan(text: event.punchLine2, style: punchLine2TextStyle),
                ],
              ),
            ),
          ),

          // Description
          if (event.description.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(event.description, style: eventLocationTextStyle),
            ),

          // Gallery
          if (event.galleryImages.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 16, bottom: 16),
              child: Text("Gallery", style: guestTextStyle),
            ),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: <Widget>[
                  for (final gallery in event.galleryImages)
                    Container(
                      margin: const EdgeInsets.only(
                        left: 16,
                        right: 16,
                        bottom: 32,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          gallery,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
