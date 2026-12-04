import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/model/event.dart';
import 'package:evently_app/providers/home_provider.dart';
import 'package:evently_app/ui/screen/home/taps/widget/event_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventsListViewSection extends StatelessWidget {
  EventsListViewSection({super.key});

  List<Event> events = [];

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<HomeProvider>(context);
    return Expanded(
      child: StreamBuilder(
        stream: getEventsStream(provider.tabIndex),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).primaryColor,
              ),
            );
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          } else {
            var eventList = snapshot.data ?? [];
            if (eventList.isEmpty) {
              return Center(child: Text('No Event Found'));
            }
            return ListView.separated(
              itemBuilder: (context, index) {
                return EventItem(event: eventList[index]);
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: context.height * 0.02);
              },
              itemCount: eventList.length,
            );
          }
        },
      ),
    );
  }

  // Future<void> getEventsOld() async {
  //   try {
  //     var collection = FirebaseUtils.getEventCollection();
  //     var data = await collection.get();
  //     for (var e in data.docs) {
  //       events.add(e.data());
  //     }
  //     setState(() {});
  //   } catch (e) {
  //     DialogUtils.showMessage(context: context, message: e.toString());
  //   }
  // }
  //
  Future<List<Event>> getEvents(int id) async {
    events.clear();
    var collection = FirebaseUtils.getEventCollection();
    QuerySnapshot<Event>? data;
    if (id == 0) {
      data = await collection.get();
    } else {
      data = await collection.where("id", isEqualTo: id).get();
    }
    for (var e in data.docs) {
      events.add(e.data());
    }
    return events;
  }

  Stream<List<Event>> getEventsStream(int id) {
    var collection = FirebaseUtils.getEventCollection();
    Stream<QuerySnapshot<Event>>? stream;
    if (id == 0) {
      stream = collection.snapshots();
    } else {
      stream = collection.where("id", isEqualTo: id).snapshots();
    }

    return stream.map((event) {
      return event.docs.map((e) => e.data()).toList();
    });
  }
}
