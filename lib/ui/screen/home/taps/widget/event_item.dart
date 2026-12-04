import 'dart:math';

import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../../core/utils/app_assets.dart';
import '../../../../../core/utils/size_utils.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../../model/event.dart';
import '../../../../../providers/app_theme_provider.dart';

class EventItem extends StatelessWidget {
  Event event;

  EventItem({super.key, required this.event});

  late UserProvider userProvider;

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    userProvider = Provider.of<UserProvider>(context);
    bool isFav = event.usersFav.contains(userProvider.user!.id);


    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor, width: 2),
        image: DecorationImage(
          image: AssetImage(
            themeProvider.isDarkMode()
                ? event.imageDark
                : event.imageLight
          ),
          fit: BoxFit.cover,
        ),
      ),
      height: height * 0.23,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: width * 0.03,
              vertical: height * 0.01,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.03,
              vertical: height * 0.01,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Theme.of(context).highlightColor,
              border: Border.all(
                color: Theme.of(context).dividerColor,
                width: 2,
              ),
            ),
            child: Text(
              DateFormat("dd/MMM").format(event.eventDate),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: width * 0.03,
              vertical: height * 0.01,
            ),
            padding: EdgeInsets.symmetric(horizontal: width * 0.03),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Theme.of(context).highlightColor,
              border: Border.all(
                color: Theme.of(context).dividerColor,
                width: 2,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    event.title,
                    style: Theme
                        .of(context)
                        .textTheme
                        .bodySmall,
                  ),
                ),
                Text(event.usersFav.length.toString()),
                IconButton(
                  onPressed: () {
                    //todo: add to favorite
                    favoriteEvents(event);
                  },
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_outline_outlined,
                    color: Theme.of(context).primaryColor,
                    size: 25,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void favoriteEvents(Event event) async {
    var collection = FirebaseUtils.getEventCollection();
    String usersId = userProvider.user!.id;
    if (event.usersFav.contains(usersId)) {
      event.usersFav.remove(usersId);
    } else {
      event.usersFav.add(usersId);
    }
    await collection.doc(event.eventId).update(event.toMap());
  }
}
