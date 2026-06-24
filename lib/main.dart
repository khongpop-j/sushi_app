import 'package:flutter/material.dart';
import 'package:project_e/pages/home_page.dart';
import 'package:project_e/pages/HomePageWithNavBar.dart';
//import 'package:project_e/pages/login.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart'; // เพิ่มการอ้างอิง CartProvider
import 'providers/bill_provider.dart'; // เพิ่มการอ้างอิง BillProvider
import 'providers/coupon_provider.dart'; // เพิ่มการอ้างอิง CouponProvider
import 'pages/promo_page.dart';
import 'screen/screen_FoieGrasSushi.dart';
import 'screen/screen_KoreanGrilledPockSushi.dart';
import 'screen/screen_SalmonIkuraSushi.dart';
import 'screen/screen_GrilledUnagiSushi.dart';
import 'screen/screen_FreshScallopSushi.dart';
import 'screen/screen_GrilledScallopSushi.dart';
import 'screen/screen_HokkaidoCrabSushi.dart';
import 'screen/screen_WagyuBeefSushi.dart';
import 'screen/screen_AkaebiShrimpSushi.dart';
import 'screen/screen_CrabStickSashimi.dart';
import 'screen/screen_MixedSashimi.dart';
import 'screen/screen_SalmonDon.dart';
import 'screen/screen_SalmonAburiDon.dart';
import 'screen/screen_GrilledUnagiWithRice.dart';
import 'screen/screen_WagyuBeefRiceBowl.dart';
import 'screen/screen_TonkatsuPorkCurryOnRice.dart';
import 'screen/screen_ShabuPorkCurryRice.dart';
import 'screen/screen_FriedShrimpCurryRice.dart';
import 'screen/screen_WagyuHamburgBeefCurryRice.dart';
import 'screen/screen_PorkTonkatsuBentoSet.dart';
import 'screen/screen_GrilledSalmonBentoSet.dart';
import 'screen/screen_KaraageChickenBentoSet.dart';
import 'screen/screen_GrilledSabaBentoSet.dart';
import 'screen/screen_BeefBentoSet.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  try{
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyB2esmaBLIGCpQNwioedGRY7isIxatTByQ", 
        appId: "1:932010615782:android:e27e7f2d117ee20cd3ec27", 
        messagingSenderId: '', 
        projectId: "shinkanzen-sushi"
    ),
    );
  } catch (e) {
    print("firebase initialization failed: $e");
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartProvider()), // CartProvider
        ChangeNotifierProvider(create: (context) => BillProvider()), // BillProvider
        ChangeNotifierProvider(create: (context) => CouponProvider()), // CouponProvider
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        //home: const LoginScreen(),
        home: HomePageWithNavBar(),
        routes: {
          '/promo_page': (context) => const PromoPage(),
          '/screen_FoieGrasSushi': (context) => const ScreenSushiFoieGrasSushi(),
          '/screen_KoreanGrilledPockSushi': (context) => const ScreenSushiKoreanGrilledPockSushi(),
          '/screen_SalmonIkuraSushi': (context) => const ScreenSalmonIkuraSushi(),
          '/screen_GrilledUnagiSushi': (context) => const ScreenGrilledUnagiSushi(),
          '/screen_FreshScallopSushi': (context) => const ScreenFreshScallopSushi(),
          '/screen_GrilledScallopSushi': (context) => const ScreenGrilledScallopSushi(),
          '/screen_HokkaidoCrabSushi': (context) => const ScreenHokkaidoCrabSushi(),
          '/screen_WagyuBeefSushi': (context) => const ScreenWagyuBeefSushi(),
          '/screen_AkaebiShrimpSushi': (context) => const ScreenAkaebiShrimpSushi(),
          '/screen_CrabStickSashimi': (context) => const ScreenCrabStickSashimi(),
          '/screen_MixedSashimi': (context) => const ScreenMixedSashimi(),
          '/screen_SalmonDon': (context) => const ScreenSalmonDon(),
          '/screen_SalmonAburiDon': (context) => const ScreenSalmonAburiDon(),
          '/screen_GrilledUnagiWithRice': (context) => const ScreenGrilledUnagiWithRice(),
          '/screen_WagyuBeefRiceBowl': (context) => const ScreenWagyuBeefRiceBowl(),
          '/screen_TonkatsuPorkCurryOnRice': (context) => const ScreenTonkatsuPorkCurryOnRice(),
          '/screen_ShabuPorkCurryRice': (context) => const ScreenShabuPorkCurryRice(),
          '/screen_FriedShrimpCurryRice': (context) => const ScreenFriedShrimpCurryRice(),
          '/screen_WagyuHamburgBeefCurryRice': (context) => const ScreenWagyuHamburgBeefCurryRice(),
          '/screen_PorkTonkatsuBentoSet': (context) => const ScreenPorkTonkatsuBentoSet(),
          '/screen_GrilledSalmonBentoSet': (context) => const ScreenGrilledSalmonBentoSet(),
          '/screen_KaraageChickenBentoSet': (context) => const ScreenKaraageChickenBentoSet(),
          '/screen_GrilledSabaBentoSet': (context) => const ScreenGrilledSabaBentoSet(),
          '/screen_BeefBentoSet': (context) => const ScreenBeefBentoSet(),
        },
      ),
    );
  }
}


 
