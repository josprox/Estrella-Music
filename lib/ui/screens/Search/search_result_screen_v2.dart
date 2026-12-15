import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:estrella_music/ui/widgets/loader.dart';
import 'package:estrella_music/ui/widgets/search_related_widgets.dart';

import 'package:estrella_music/ui/navigator.dart';
import 'package:estrella_music/ui/theme/app_layout.dart';
import 'search_result_screen_controller.dart';
import 'package:estrella_music/ui/widgets/nebula_background.dart';
import 'package:estrella_music/generated/l10n.dart';
import 'package:estrella_music/utils/localization/l10n_extensions.dart';

class SearchResultScreenBN extends StatelessWidget {
  const SearchResultScreenBN({super.key});

  @override
  Widget build(BuildContext context) {
    final SearchResultScreenController searchResScrController =
        Get.find<SearchResultScreenController>();
    final isDesktopLayout = AppLayout.isExpanded(context);

    return Scaffold(
      backgroundColor: isDesktopLayout ? Colors.transparent : null,
      body: Stack(
        children: [
          if (!isDesktopLayout)
            NebulaBackground(seedString: searchResScrController.queryString),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.only(top: isDesktopLayout ? 18.0 : 8.0),
              child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: isDesktopLayout ? 16 : 0),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 48,
                        child: Center(
                          child: IconButton(
                            onPressed: () {
                              Get.nestedKey(ScreenNavigationSetup.id)!
                                  .currentState!
                                  .pop();
                            },
                            icon: Icon(isDesktopLayout
                                ? Icons.arrow_back_rounded
                                : Icons.arrow_back_ios_new),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.current.searchRes,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: isDesktopLayout
                                  ? Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(fontWeight: FontWeight.w800)
                                  : Theme.of(context).textTheme.titleLarge,
                            ),
                            Obx(
                              () => Text(
                                "${S.current.for1} \"${searchResScrController.queryString.value}\"",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Filter Chips (BloomeeTunes style)
                Obx(() {
                  if (searchResScrController.filters.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return SizedBox(
                    height: 46,
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      itemCount: searchResScrController.filters.length,
                      itemBuilder: (context, index) {
                        final filterName =
                            searchResScrController.filters[index];
                        final isSelected =
                            searchResScrController.currentFilter.value ==
                                filterName;

                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ActionChip(
                            backgroundColor: isSelected
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context)
                                    .colorScheme
                                    .onSurface
                                    .withValues(alpha: 0.08),
                            side: BorderSide(
                              color: isSelected
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.05),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            labelStyle: TextStyle(
                              color: isSelected
                                  ? Theme.of(context).colorScheme.onPrimary
                                  : Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.8),
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              fontSize: 13,
                            ),
                            label: Text(
                              filterName == 'All'
                                  ? S.current.results
                                  : filterName
                                      .toLowerCase()
                                      .removeAllWhitespace
                                      .t,
                            ),
                            onPressed: () =>
                                searchResScrController.applyFilter(filterName),
                          ),
                        );
                      },
                    ),
                  );
                }),
                const SizedBox(height: 10),

                // Main Content Area
                Expanded(
                  child: Obx(() {
                    if (searchResScrController.isResultContentFetced.isTrue &&
                        searchResScrController.filters.length <= 1) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              S.current.nomatch,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                                "'${searchResScrController.queryString.value}'"),
                          ],
                        ),
                      );
                    } else if (searchResScrController
                        .isResultContentFetced.isTrue) {
                      return const ResultWidget(isv2Used: true);
                    } else {
                      return const Center(child: AppLoadingIndicator());
                    }
                  }),
                )
              ],
            ),
            ),
          ),
        ],
      ),
    );
  }
}
