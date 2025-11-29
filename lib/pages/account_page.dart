import 'package:flutter/material.dart';
import 'package:baucapp/models/Account.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'LoginScreen.dart';

class AccountPage extends StatefulWidget {
  @override
  _AccountPageState createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  //List<Account?> userData =[];
  Account? account;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? '';
    final userId = prefs.getInt('idStud');
    if (token.isEmpty) {
      // إذا كان التوكن فارغًا، قم بإعادة التوجيه إلى صفحة تسجيل الدخول
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
      return;
    }

    final apiUrl = Uri.parse(
      'http://185.112.188.214:82/api/MoneyStud/GetMoney/$userId',
    );
    final response = await http.get(
      apiUrl,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> userDataMap = json.decode(response.body);
      setState(() {
        account = Account(
          academicYearName: userDataMap["academicYearName"],
          totalNonRequired: userDataMap["tuitionRequired"].toDouble(),
          totalPaidAmount: userDataMap["tuitionPaid"].toDouble(),
          disCountAll: userDataMap["discountAmount"].toDouble(),
          remainingAmount: userDataMap["remainingAmount"].toDouble(),
          paidPercentage: userDataMap["paidPercentage"].toDouble(),
          remainingpercentage: userDataMap["remainingPercentage"].toDouble(),
        );
      });
    } else {
      print('فشل جلب بيانات المستخدم');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('معلومات الطالب'),
        backgroundColor: Colors.greenAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: <Widget>[
            _buildDataItem(
              context,
              'السنة الدراسية',
              '${account?.academicYearName}',
            ),
            _buildDataItem(
              context,
              'المبلغ الكلي للقسط',
              '${account?.totalNonRequired}',
            ),
            _buildDataItem(
              context,
              'المبلغ المدفوع',
              '${account?.totalPaidAmount}',
            ),
            _buildDataItem(context, 'التخفيض', '${account?.disCountAll}'),
            _buildDataItem(context, 'المتبقي', '${account?.remainingAmount}'),
          ],
        ),
      ),
    );
  }
}
//${userData!.id_Stud}

Widget _buildDataItem(BuildContext context, String title, String value) {
  return Card(
    elevation: 4.0,
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18.0,
              color: Colors.blue,
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 16.0),
          ),
          // Divider(), // إضافة خط فاصل بين كل عنصر
        ],
      ),
    ),
  );
}

/*
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('بيانات الحساب'),
      ),
      body: account != null
          ? ListView(
        children: [
          ListTile(
            title: Text('اسم السنة: ${account?.yearName?? 'غير متوفر'}'),
          ),
          ListTile(
            title: Text('المبلغ الإجمالي: ${account?.priceAll}'),
          ),
          ListTile(
            title: Text('الخصم الإجمالي: ${account?.disCountAll}'),
          ),
          ListTile(
            title: Text('الخصم الفرعي: ${account?.subAll}'),
          ),
          ListTile(
            title: Text('المبلغ المتبقي: ${account?.moneyll}'),
          ),
        ],
      )
          : Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}*/
