
import '../../flavours.dart';
import 'app_config.dart';

class AppUrlConfig implements AppConfig{
  @override
  String get baseUrl =>getUrl();

 String getUrl() {
   switch(F.appFlavour){

     case Flavour.DEMO:
       // return "https://app.umtcindia.com/mobileapp/";
       return "https://umtcindia.co.in/mobileapp/";
     case Flavour.LIVE:
       return "https://umtcindia.co.in/mobileapp/";
       default:
         return "https://umtcindia.co.in/mobileapp/";
   }
 }

}