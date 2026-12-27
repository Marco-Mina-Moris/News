import 'package:flutter/material.dart';

import '../../../model/SourceResponse.dart';
import '../../../utils/app_colors.dart';
import '../news/news_widget.dart';
import 'source_name_item.dart';

class SourceTabWidget extends StatefulWidget {
  List<Source> sourcesList;

  SourceTabWidget({super.key, required this.sourcesList});

  @override
  State<SourceTabWidget> createState() => _SourceTabWidgetState();
}

class _SourceTabWidgetState extends State<SourceTabWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: widget.sourcesList.length,
        child: Column(
          children: [
            TabBar(
                onTap: (index) {
                  selectedIndex = index;
                  setState(() {});
                },
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                dividerColor: AppColors.transparentColor,
                indicatorColor: Theme.of(context).indicatorColor,
                tabs: widget.sourcesList.map((source) {
                  return SourceNameItem(
                      source: source,
                      isSelected:
                          selectedIndex == widget.sourcesList.indexOf(source));
                }).toList()),
            Expanded(
                // The key makes each source load its own articles; without it the first source's stay on screen.
                child: NewsWidget(
                    key: ValueKey(widget.sourcesList[selectedIndex].id),
                    source: widget.sourcesList[selectedIndex]))
          ],
        ));
  }
}
