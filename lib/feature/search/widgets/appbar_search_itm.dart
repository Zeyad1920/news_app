import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:new_app/feature/search/widgets/custom_text_field.dart';

class AppBarSearchItm extends StatelessWidget implements PreferredSizeWidget {
  const AppBarSearchItm({
    super.key,
    required TextEditingController searchController,
    this.onSubmitted,
  }) : _searchController = searchController;
  final ValueChanged<String>? onSubmitted;

  final TextEditingController _searchController;

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: CustomTextField(
        hintText: 'search'.tr() + '...',
        controller: _searchController,
        onSubmitted: onSubmitted,
        suffixIcon: Icon(Icons.search, color: Colors.grey),
      ),
      actions: [
        TextButton(
          onPressed: () {
            if (_searchController.text.isNotEmpty) {
              _searchController.clear();
            } else {
              if (context.canPop()) {
                GoRouter.of(context).pop();
              }
            }
          },
          child: Text('cancel'.tr()),
        ),
        IconButton(
          onPressed: () {
            if (context.locale.languageCode == "en") {
              context.setLocale(Locale("ar"));
            } else {
              context.setLocale(Locale("en"));
            }
          },
          icon: Icon(Icons.language),
        ),
      ],
    );
  }
}
