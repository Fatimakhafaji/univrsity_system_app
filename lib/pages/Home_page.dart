import 'package:baucapp/Widget/logout_Button.dart';
import 'package:baucapp/business_logic/cubit/auth_state.dart';
import 'package:baucapp/business_logic/cubit/authentication_cubit.dart';
import 'package:baucapp/business_logic/cubit/mangerCubit.dart';
import 'package:baucapp/business_logic/cubit/manger_state.dart';
import 'package:baucapp/models/MangerData.dart';
import 'package:baucapp/pages/WelcomeScreen.dart';
import 'package:baucapp/theming/university_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:baucapp/Repository/student_data_repository.dart';
import 'package:baucapp/web_services/students_web_service.dart';
import 'package:baucapp/theming/colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';

class HomeScreenPage extends StatefulWidget {
  const HomeScreenPage({super.key});

  @override
  _HomeScreenPageState createState() => _HomeScreenPageState();
}

class _HomeScreenPageState extends State<HomeScreenPage> {
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isBaqubaFilter = true;
  int _idYear = 105; // القيمة الافتراضية
  bool _isLoading = false;

  Future<void> _selectStartDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _startDate) {
      setState(() {
        _startDate = picked;
      });
    }
  }

  Future<void> _selectEndDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _endDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _endDate) {
      setState(() {
        _endDate = picked;
      });
    }
  }

  void _applyFilters() {
    final mangerCubit = context.read<MangerCubit>();
    if (_startDate != null && _endDate != null) {
      setState(() {
        _isLoading = true; // ابدأ التحميل
      });
      mangerCubit
          .fetchAllData(
            startDate: DateFormat('yyyy-MM-dd').format(_startDate!),
            endDate: DateFormat('yyyy-MM-dd').format(_endDate!),
            isBaqubaFilter: _isBaqubaFilter,
          )
          .whenComplete(() {
            setState(() {
              _isLoading = false; // انتهى التحميل
            });
          });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('يرجى اختيار تاريخ البداية والنهاية')),
      );
    }
  }

  void _clearFilters() {
    setState(() {
      _startDate = null; // إعادة تعيين تاريخ البداية
      _endDate = null; // إعادة تعيين تاريخ النهاية
      _isBaqubaFilter = true; // إعادة تعيين فلتر بعقوبة إلى قيمته الافتراضية
      _isLoading = true; // ابدأ التحميل
    });

    final mangerCubit = context.read<MangerCubit>();
    // جلب البيانات الأولية (بدون فلاتر تاريخ، وفلتر بعقوبة بالقيمة الافتراضية)
    mangerCubit
        .fetchAllData(
          startDate: '',
          endDate: '',
          isBaqubaFilter: true, // تأكد من إرسال القيمة الافتراضية
        )
        .whenComplete(() {
          setState(() {
            _isLoading = false; // انتهى التحميل
          });
        });
  }

  /*if (_startDate != null && _endDate != null) {
      mangerCubit.fetchScholarship(
        startDate: DateFormat('yyyy-MM-dd').format(_startDate!),
        endDate: DateFormat('yyyy-MM-dd').format(_endDate!),
        //_isBaqubaFilter,
      );
      mangerCubit.fetchFirstStage(
        // _idYear,
        startDate: DateFormat('yyyy-MM-dd').format(_startDate!),
        endDate: DateFormat('yyyy-MM-dd').format(_endDate!),
        // _isBaqubaFilter,
      );
      mangerCubit.fetchRemainingStagess(
        // _idYear,
        startDate: DateFormat('yyyy-MM-dd').format(_startDate!),
        endDate: DateFormat('yyyy-MM-dd').format(_endDate!),
        // _isBaqubaFilter,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('يرجى اختيار تاريخ البداية والنهاية')),
      );
    }
  }*/

  @override
  @override
  /*void initState() {
    super.initState();
    context.read<MangerCubit>().fetchScholarship();
    context.read<MangerCubit>().fetchFirstStage();
    context.read<MangerCubit>().fetchRemainingStagess();
  }*/
  void didChangeDependencies() {
    super.didChangeDependencies();
    final mangerCubit = context.read<MangerCubit>();
    if (mangerCubit.state is MangerInitial) {
      mangerCubit.fetchAllData(
        startDate: '',
        endDate: '',
        isBaqubaFilter: _isBaqubaFilter,
      );
    }
  }
  /* if (mounted) {
      final mangerCubit = context.read<MangerCubit>();
      /*final defaultStartDate = DateTime.now();
      final defaultEndDate = DateTime.now();*/
      mangerCubit
          .fetchScholarship(
            //_idYear,
            /* DateFormat('yyyy-MM-dd').format(defaultStartDate),
        DateFormat('yyyy-MM-dd').format(defaultEndDate),*/
            //_isBaqubaFilter,
            startDate: '',
            endDate: '',
          )
          .then((_) {
            print('Scholarship data fetched');
          })
          .catchError((error) {
            print('Error fetching scholarship: $error');
          });
      Future.delayed(const Duration(milliseconds: 100), () {
        mangerCubit
            .fetchFirstStage(
              //  _idYear,
              /* DateFormat('yyyy-MM-dd').format(defaultStartDate),
        DateFormat('yyyy-MM-dd').format(defaultEndDate),*/
              startDate: '',
              endDate: '',
              // _isBaqubaFilter,
            )
            .then((_) {
              print('Scholarship data fetched');
            })
            .catchError((error) {
              print('Error fetching scholarship: $error');
            });
      });
      Future.delayed(const Duration(milliseconds: 200), () {
        mangerCubit
            .fetchRemainingStagess(
              //  _idYear,
              /* DateFormat('yyyy-MM-dd').format(defaultStartDate),
        DateFormat('yyyy-MM-dd').format(defaultEndDate),*/
              startDate: '',
              endDate: '',
              // _isBaqubaFilter,
            )
            .then((_) {
              print('Scholarship data fetched');
            })
            .catchError((error) {
              print('Error fetching scholarship: $error');
            });
      });
    }
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UniversityColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: UniversityColors.darkGreen,
        title: Center(
          child: Text(
            'التقارير الدراسية',
            style: TextStyle(
              color: UniversityColors.white,
              fontSize: 20,
              fontFamily: 'Elmessiri',
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.power_settings_new_outlined,
              color: UniversityColors.cardBackground,
            ),
            onPressed: () {
              context.read<AuthenticationCubit>().logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const LogoutButton(),
                ), // الانتقال إلى شاشة الترحيب
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.green[100]!, Colors.green[300]!],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(8.0.sp),
              child: Card(
                elevation: 4.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0.sp),
                ),
                color: UniversityColors.cardBackground,
                child: Padding(
                  padding: EdgeInsets.all(12.0.sp),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        // أضف Flexible هنا
                        child: _buildDatePicker(
                          'تاريخ البداية',
                          _startDate,
                          _selectStartDate,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Flexible(
                        // وأضف Flexible هنا أيضاً
                        child: _buildDatePicker(
                          'تاريخ النهاية',
                          _endDate,
                          _selectEndDate,
                        ),
                      ),
                      /* SizedBox(width: 10.w),
                        Flexible(
                          child: DropdownButton<int>(
                            value: _idYear,
                            items:
                                List.generate(21, (index) => 100 + index).map((
                                  int value,
                                ) {
                                  return DropdownMenuItem<int>(
                                    value: value,
                                    child: Text(value.toString()),
                                  );
                                }).toList(),
                            onChanged: (int? newValue) {
                              setState(() {
                                _idYear = newValue!;
                              });
                            },
                            hint: const Text('اختر السنة'),
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: UniversityColors.darkGreen,
                            ),
                            dropdownColor: UniversityColors.cardBackground,
                          ),
                        ),*/
                      SizedBox(width: 10.w),
                      Row(
                        children: [
                          /*Text(
                            'فلتر خسب المنطقة', // أضف هذا النص إلى AppLocalizations
                            style:TextStyle(fontSize: 14.sp,),
                          ),*/
                          Switch(
                            value: _isBaqubaFilter,
                            onChanged: (bool value) {
                              setState(() {
                                _isBaqubaFilter = value;
                              });
                            },
                            activeColor: UniversityColors.darkGreen,
                          ),
                        ],
                      ),
                      ElevatedButton.icon(
                        onPressed: _applyFilters,
                        icon: const Icon(
                          Icons.filter_list,
                          color: Colors.white,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: UniversityColors.darkGreen,
                          padding: EdgeInsets.symmetric(
                            horizontal: 30.w,
                            vertical: 12.h,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          elevation: 5,
                        ),
                        label: Text(
                          '',
                          style: TextStyle(color: UniversityColors.white),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child:
                            _isLoading
                                ? const Center(
                                  child: CircularProgressIndicator(
                                    color: UniversityColors.darkGreen,
                                  ),
                                )
                                : ElevatedButton.icon(
                                  onPressed:
                                      _clearFilters, // 💡 استدعاء دالة إلغاء الفلاتر
                                  icon: const Icon(
                                    Icons.delete_forever_outlined,
                                    color: UniversityColors.white,
                                  ),
                                  label: Text(
                                    '', // أضف هذا النص
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: UniversityColors.darkGreen,
                                    side: const BorderSide(
                                      color: UniversityColors.lightGreen,
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10.w,
                                      vertical: 12.h,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    elevation: 5,
                                  ),
                                ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(8.0.sp),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      elevation: 4.0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0.sp),
                      ),
                      color: Colors.white,
                      child: Padding(
                        padding: EdgeInsets.all(12.0.sp),
                        child: Text(
                          'التقرير المالي ',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                            color: UniversityColors.textDark,
                            fontFamily: 'ElMessiri', // لون متناسق مع التصميم
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    _buildTableSection(
                      title:
                          AppLocalizations.of(context)?.scholarshipStudents ??
                          'طلاب المنحة الدراسية',

                      cubit: context.read<MangerCubit>(),

                      expectedDataType: 'scholarship',
                    ),
                    SizedBox(height: 20.h),
                    _buildTableSection(
                      title:
                          AppLocalizations.of(context)?.firstStageStudents ??
                          'طلاب المرحلة الأولى',

                      cubit: context.read<MangerCubit>(),
                      expectedDataType: 'firstStage',
                    ),
                    SizedBox(height: 20.h),
                    _buildTableSection(
                      title:
                          AppLocalizations.of(context)?.remainingStages ??
                          'طلاب المراحل المتبقية',

                      cubit: context.read<MangerCubit>(),
                      expectedDataType: 'remainingStages',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDatePicker(String label, DateTime? date, Function onTap) {
    return GestureDetector(
      onTap: () => onTap(context),
      child: Container(
        constraints: BoxConstraints(maxWidth: 150.w), // حد أقصى للعرض
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.0.sp),
          border: Border.all(color: UniversityColors.lightGreen),
        ),
        child: Center(
          child: Text(
            date != null ? DateFormat('yyyy-MM-dd').format(date) : label,
            style: TextStyle(
              fontSize: 14.sp,
              color: date != null ? UniversityColors.darkGreen : Colors.grey,
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis, // تقصير النص إذا زاد عن المساحة
          ),
        ),
      ),
    );
  }

  Widget _buildTableSection({
    required String title,
    required MangerCubit cubit,
    required String expectedDataType,
  }) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0.sp),
      ),
      color: Colors.white,

      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.0.sp),
        decoration: BoxDecoration(
          //gradient: LinearGradient(
          color: UniversityColors.cardBackground,

          //  ),
          borderRadius: BorderRadius.circular(15.0.sp),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18.sp,
                color: UniversityColors.darkGreen,
                fontFamily: 'ElMessiri',
              ),
            ),
            SizedBox(height: 10.h),
            BlocBuilder<MangerCubit, mangerState>(
              bloc: cubit,
              builder: (context, state) {
                if (state is MangerLoading)
                  return const Center(child: CircularProgressIndicator());
                if (state is MangerLoaded) {
                  List<mangerdataviewModel> dataToShow = [];
                  if (expectedDataType == 'scholarship') {
                    dataToShow = state.scholarshipData;
                  } else if (expectedDataType == 'firstStage') {
                    dataToShow = state.firstStageData;
                  } else if (expectedDataType == 'remainingStages') {
                    dataToShow = state.remainingStagesData;
                  }
                  if (dataToShow.isEmpty)
                    return Center(
                      child: Text(
                        AppLocalizations.of(context)?.noDataAvailable ??
                            'لا توجد بيانات',
                      ),
                    );
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columnSpacing: 20.0.w,
                      dataRowHeight: 40.h,
                      headingRowHeight: 45.h,
                      horizontalMargin: 12.w,

                      columns: [
                        DataColumn(
                          label: Text(
                            'القسم',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: UniversityColors.textDark,
                              fontFamily: 'ElMessiri',
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            'الصافي',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: UniversityColors.textDark,
                              fontFamily: 'ElMessiri',
                            ),
                          ),
                        ),
                        DataColumn(
                          label: Text(
                            'الطلاب',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: UniversityColors.textDark,
                              fontFamily: 'ElMessiri',
                            ),
                          ),
                        ),
                      ],
                      rows:
                          dataToShow.map((college) {
                            return DataRow(
                              cells: [
                                DataCell(
                                  SizedBox(
                                    width: 100.w,
                                    child: Text(
                                      '${college.admissionChannel}',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: UniversityColors.textDark,
                                        fontFamily: 'ElMessiri',
                                      ),
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    college.totalPaidAmount != null
                                        ? NumberFormat(
                                          '#,###',
                                        ).format(college.totalPaidAmount)
                                        : 'N/A',
                                  ),
                                ),
                                DataCell(
                                  Text(
                                    college.studentCount != null
                                        ? NumberFormat(
                                          '#,###',
                                        ).format(college.studentCount)
                                        : 'N/A',
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                    ),
                  );
                }
                if (state is MangerError)
                  return Center(
                    child: Text(
                      '${AppLocalizations.of(context)?.error ?? 'خطأ'}: ${state.message}',
                    ),
                  );
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}
