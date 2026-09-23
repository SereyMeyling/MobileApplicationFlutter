import 'package:coolapp/30widget/10app-nav-bar.dart';
import 'package:coolapp/30widget/11drawer.dart';
import 'package:coolapp/30widget/12sliver-app-bar.dart';
import 'package:coolapp/30widget/13app-bar.dart';
import 'package:coolapp/30widget/14animated-container.dart';
import 'package:coolapp/30widget/15media-query.dart';
import 'package:coolapp/30widget/16alert-dialog.dart';
import 'package:coolapp/30widget/17text_styling.dart';
import 'package:coolapp/30widget/18rich_text.dart';
import 'package:coolapp/30widget/19timer.dart';
import 'package:coolapp/30widget/1container.dart';
import 'package:coolapp/30widget/20page-view.dart';
import 'package:coolapp/30widget/21stackwidget.dart';
import 'package:coolapp/30widget/22textinput.dart';
import 'package:coolapp/30widget/23icon.dart';
import 'package:coolapp/30widget/24slider.dart';
import 'package:coolapp/30widget/25date-picker.dart';
import 'package:coolapp/30widget/27time-picker.dart';
import 'package:coolapp/30widget/28modern-wheel-scroll.dart';
import 'package:coolapp/30widget/29slidable.dart';
import 'package:coolapp/30widget/2expanded.dart';
import 'package:coolapp/30widget/30slideToWidget.dart';
import 'package:coolapp/30widget/3col-and-row.dart';
import 'package:coolapp/30widget/4listview.dart';
import 'package:coolapp/30widget/5round_corners.dart';
import 'package:coolapp/30widget/6image_asset.dart';
import 'package:coolapp/30widget/7grid_view.dart';
import 'package:coolapp/30widget/8gesture_detector.dart';
import 'package:coolapp/30widget/9bottom-nav-bar.dart';
import 'package:coolapp/GetX/getx.dart';
import 'package:coolapp/GetX2/screens/home_getx_screen.dart';
import 'package:coolapp/Http/httpScreen.dart';
import 'package:coolapp/LocalEvents/ui/homepage/homepage.dart';
import 'package:coolapp/flutterlesson/18PassingDataBetweenscreen.dart';
import 'package:coolapp/flutterlesson/19listview_search.dart';
import 'package:coolapp/flutterlesson/1widget.dart';
import 'package:coolapp/flutterlesson/20allwidget.dart';
import 'package:coolapp/flutterlesson/21basicslist.dart';
import 'package:coolapp/flutterlesson/22Longlist.dart';
import 'package:coolapp/flutterlesson/23GridList.dart';
import 'package:coolapp/flutterlesson/24Tabbar.dart';
import 'package:coolapp/flutterlesson/25SnackBar.dart';
import 'package:coolapp/30widget/26DragDropList.dart';
import 'package:coolapp/flutterlesson/26GetStorage/GetStorage.dart';
import 'package:coolapp/flutterlesson/26GetStorage/createdata.dart';
import 'package:coolapp/flutterlesson/2RowColumn.dart';
import 'package:coolapp/flutterlesson/3Login.dart';
import 'package:coolapp/flutterlesson/4example.dart';
import 'package:coolapp/flutterlesson/5navigationandcard/5cardPage.dart';
import 'package:coolapp/flutterlesson/6ListTile.dart';
import 'package:coolapp/flutterlesson/7FacebookFeed.dart';
import 'package:coolapp/flutterlesson/8button.dart';
import 'package:coolapp/flutterlesson/9GridView.dart';
import 'package:coolapp/flutterlesson/10HeroWidgetAnimation.dart';
import 'package:coolapp/flutterlesson/11Stack.dart';
import 'package:coolapp/flutterlesson/12FormScreen.dart';
import 'package:coolapp/flutterlesson/13futureBuilder.dart';
import 'package:coolapp/flutterlesson/14ScrollingPagination/scrollscreen.dart';
import 'package:coolapp/flutterlesson/15pageview.dart';
import 'package:coolapp/flutterlesson/16SearchBarAndAnchor.dart';
import 'package:coolapp/flutterlesson/17Listview_builder.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/material.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const Home());
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      routes: {
        // 30 widget
        "container": (context) => ContainerScreen(),
        "expanded": (context) => ExpandedScreen(),
        "col_row": (context) => RowAndColumn(),
        "list_view": (context) => ListViewScreen(),
        "round_corners": (context) => RoundCornersScreen(),
        "image_asset": (context) => ImageAssetScreen(),
        "grid_view": (context) => gridViewScreen(),
        "gesture_detector": (context) => gesture_detectorScreen(),
        "bottom-nav-bar": (context) => BottomNavBarScreen(),
        "app-nav-bar": (context) => AppNavBarScreen(),
        "drawer": (context) => drawerScreen(),
        "sliver-app-bar": (context) => SliverAppBarScreen(),
        "app-bar": (context) => AppBarScreen(),
        "animated-container": (context) => animatedContainerScreen(),
        "media-query": (context) => mediaqueryScreen(),
        "alert-dialog": (context) => AlertDialogScreen(),
        "text_styling": (context) => text_stylingScreen(),
        "rich_text": (context) => RichTextScreen(),
        "timer": (context) => timerScreen(),
        "page-view": (context) => PageViewviewScreen(),
        "stackwidget": (context) => StackWidgetScreen(),
        "textinput": (context) => TextInputScreen(),
        "icon": (context) => IconScreen(),
        "slider": (context) => SliderScreen(),
        "date-picker": (context) => DatePickerScreen(),
        "drag_drop_list": (context) => DragDropListScreen(),
        "time-picker": (context) => TimePickerScreen(),
        "modern-wheel-scroll": (context) => ModernWheelScroll(),
        "slidable": (context) => SlidableScreen(),
        "slideToWidget": (context) => SlideWidgetScreen(),

        // other
        "mywidget": (context) => MyWidget(),
        "rowandcolumn": (context) => RownANDColumn(),
        "login": (context) => MyLogin(),
        "example4": (context) => Example4s(),
        "card": (context) => CardPage(),
        "listtile": (context) => ListTileExample(),
        "facebookfeed": (context) => FacebookFeed(),
        "button": (context) => Button(),
        "gridview": (context) => GridViewExample(),
        "herowidget": (context) => HeroWidgetAnimation(),
        "stack": (context) => StackExample(),
        "signup": (context) => FormScreen(),
        "future": (context) => FutureBuilderScreen(),
        "pagination": (context) => ScrollscreenPaginate(),
        "pageview": (context) => PageViewScreen(),
        "searchbar_anchor": (context) => SearchBarAndAnchor(),
        "listview-builder": (context) => ListviewBuilderScreen(),
        "passing-data": (context) => PassingDataBetweenScreen(),
        "listview_search": (context) => ListViewSearch(),
        "all-widget": (context) => Allwidget(),
        "basiclist": (context) => BasicListsScreen(),
        "longlist": (context) => LongListScreen(),
        "gridlist": (context) => GridListScreen(),
        "tabbar": (context) => TabScreen(),
        "snackbar": (context) => SnackBarScreen(),
        "get-storage": (context) => GetStorageScreen(),
        "create-data-get-storage": (context) => CreateDataScreen(),

        // local event
        "homeLocalEvent": (context) => HomepageLocalEventScreen(),
        
        // getx
        "getx": (context) => GetXScreen(),

        // http
        "http": (context) => HttpScreen(),

        // getx2
        "getx2": (context) => HomeGetxScreen(),
      },

      initialRoute: "getx",
    );
  }
}
