import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/model/event.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/utils/size_utils.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../common/widgets/custom_text_field.dart';
import '../widget/event_item.dart';

class FavoriteTap extends StatelessWidget {
  FavoriteTap({super.key});

  late UserProvider userProvider;

  @override
  Widget build(BuildContext context) {
    userProvider = Provider.of<UserProvider>(context);
    var height = context.height;
    return Column(
      spacing: height * 0.02,
      children: [
        CustomTextField(
          hintText: AppLocalizations.of(context)!.search_event,
          hintStyle: Theme.of(context).textTheme.bodyLarge,
          suffixIcon: Icon(
            Icons.search,
            size: 30,
            color: Theme.of(context).primaryColor,
          ),
        ),
        Expanded(
          child: StreamBuilder(
            stream: getFavoriteEvents(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator(),);
              } else if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()),);
              } else {
                var events = snapshot.data ?? [];
                if (events.isEmpty) {
                  return Center(child: Text("No Favorite Found"),);
                }
                return ListView.separated(
                  itemBuilder: (context, index) {
                    return EventItem(event: events[index]);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: height * 0.02);
                  },
                  itemCount: events.length,
                );
              }
            },
          ),
        ),
      ],
    );
  }

  Stream<List<Event>> getFavoriteEvents() {
    // FirebaseAuth.instance.currentUser!.uid;
    String usersId = userProvider.user!.id;
    var collection = FirebaseUtils.getEventCollection();
    var stream = collection
        .where("usersFav", arrayContains: usersId)
        .snapshots();

    return stream.map((event) {
      return event.docs.map((e) {
        return e.data();
      },).toList();
    },);

  }
}
