
import 'package:coolapp/LocalEvents/model/event.dart';
import 'package:coolapp/LocalEvents/ui/event_details/event_detail_Backgorund.dart';
import 'package:coolapp/LocalEvents/ui/event_details/event_detail_content.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventDetailsPage extends StatelessWidget {
  final Event event;

  const EventDetailsPage({
    super.key,
    required this.event,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Provider<Event>.value(
        value: event,
        child: Stack(
          fit: StackFit.expand,
          children: const <Widget>[
            EventdetailBackground(),
            EventDetailContent(),
          ],
        ),
      ),
    );
  }
}

