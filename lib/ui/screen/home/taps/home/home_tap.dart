import 'package:evently_app/providers/home_provider.dart';
import 'package:evently_app/ui/screen/home/taps/home/widget/events_list_section.dart';
import 'package:evently_app/ui/screen/home/taps/home/widget/events_list_view_section.dart';
import 'package:evently_app/ui/screen/home/taps/home/widget/header_section.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/utils/size_utils.dart';

class HomeTap extends StatefulWidget {
  const HomeTap({super.key});

  @override
  State<HomeTap> createState() => _HomeTapState();
}

class _HomeTapState extends State<HomeTap> {

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    return ChangeNotifierProvider(
      create: (context) => HomeProvider(),
      builder: (context, child) {
        return Column(
          spacing: height * 0.02,
          children: [
            HeaderSection(),
            EventsListSection(),
            EventsListViewSection(),
          ],
        );
      },
    );
  }


// Widget _widgetEventListViewSection() {
//   return Expanded(
//     child: StreamBuilder(
//       stream: getEventsStream(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(
//             child: CircularProgressIndicator(
//               color: Theme.of(context).primaryColor,
//             ),
//           );
//         } else if (snapshot.hasError) {
//           return Center(child: Text(snapshot.error.toString()));
//         } else {
//           var eventList = snapshot.data ?? [];
//           if (eventList.isEmpty) {
//             return Center(child: Text('No Event Found'));
//           }
//           return ListView.separated(
//             itemBuilder: (context, index) {
//               return EventItem(event: eventList[index]);
//             },
//             separatorBuilder: (context, index) {
//               return SizedBox(height: context.height * 0.02);
//             },
//             itemCount: eventList.length,
//           );
//         }
//       },
//     ),
//   );
// }

}
