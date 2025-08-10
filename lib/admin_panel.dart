import 'package:flutter/material.dart';
import 'package:pps_motor_new/generated/l10n.dart';
import 'package:pps_motor_new/database.dart';

class AdminPanel extends StatefulWidget {
  const AdminPanel({super.key});

  @override
  State<AdminPanel> createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel>
    with SingleTickerProviderStateMixin {
  final TextEditingController _motorIdController = TextEditingController();
  final TextEditingController _ownerController = TextEditingController();
  final TextEditingController _statusController = TextEditingController();
  final TextEditingController _currentStageController = TextEditingController();
  final Map<String, TextEditingController> _stageCostControllers = {};
  final Map<String, TextEditingController> _stageDefectsControllers = {};
  final Map<String, TextEditingController> _stageNotesControllers = {};
  final Map<String, TextEditingController> _stageLastUpdateControllers = {};

  @override
  void initState() {
    super.initState();
    for (var stage in [
      'استقبال',
      'فحص',
      'مخرطة',
      'ميكانيكا',
      'لحام',
      'طلاء',
      'تسليم'
    ]) {
      _stageCostControllers[stage] = TextEditingController();
      _stageDefectsControllers[stage] = TextEditingController();
      _stageNotesControllers[stage] = TextEditingController();
      _stageLastUpdateControllers[stage] = TextEditingController();
    }
  }

  void _addMotor() {
    final motorId = _motorIdController.text.trim();
    final owner = _ownerController.text.trim().toLowerCase();
    final status = _statusController.text.trim();
    final currentStage = _currentStageController.text.trim().isEmpty
        ? 'استقبال'
        : _currentStageController.text.trim();

    if (motorId.isEmpty || owner.isEmpty || status.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.errorEmpty),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          animation: CurvedAnimation(
            parent: AnimationController(
              vsync: this,
              duration: const Duration(milliseconds: 500),
            )..forward(),
            curve: Curves.easeInOut,
          ),
        ),
      );
      return;
    }

    if (!userDatabase.containsKey(owner)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.errorUserExists),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          animation: CurvedAnimation(
            parent: AnimationController(
              vsync: this,
              duration: const Duration(milliseconds: 500),
            )..forward(),
            curve: Curves.easeInOut,
          ),
        ),
      );
      return;
    }

    if (motorDatabase.containsKey(motorId)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.motorExists),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          animation: CurvedAnimation(
            parent: AnimationController(
              vsync: this,
              duration: const Duration(milliseconds: 500),
            )..forward(),
            curve: Curves.easeInOut,
          ),
        ),
      );
      return;
    }

    motorDatabase[motorId] = {
      'status': status,
      'owner': owner,
      'lastUpdate': DateTime.now().toString().substring(0, 10),
      'currentStage': currentStage,
      'stages': {
        'استقبال': {
          'cost': _stageCostControllers['استقبال']!.text.isEmpty
              ? 100
              : int.parse(_stageCostControllers['استقبال']!.text),
          'defects': _stageDefectsControllers['استقبال']!.text.isEmpty
              ? 'لا يوجد'
              : _stageDefectsControllers['استقبال']!.text,
          'notes': _stageNotesControllers['استقبال']!.text.isEmpty
              ? 'تم الاستلام'
              : _stageNotesControllers['استقبال']!.text,
          'lastUpdate': _stageLastUpdateControllers['استقبال']!.text.isEmpty
              ? DateTime.now().toString().substring(0, 10)
              : _stageLastUpdateControllers['استقبال']!.text,
        },
        'فحص': {
          'cost': _stageCostControllers['فحص']!.text.isEmpty
              ? 200
              : int.parse(_stageCostControllers['فحص']!.text),
          'defects': _stageDefectsControllers['فحص']!.text.isEmpty
              ? 'غير محدد'
              : _stageDefectsControllers['فحص']!.text,
          'notes': _stageNotesControllers['فحص']!.text.isEmpty
              ? 'تحت الفحص'
              : _stageNotesControllers['فحص']!.text,
          'lastUpdate': _stageLastUpdateControllers['فحص']!.text.isEmpty
              ? 'غير متوفر'
              : _stageLastUpdateControllers['فحص']!.text,
        },
        'مخرطة': {
          'cost': _stageCostControllers['مخرطة']!.text.isEmpty
              ? 300
              : int.parse(_stageCostControllers['مخرطة']!.text),
          'defects': _stageDefectsControllers['مخرطة']!.text.isEmpty
              ? 'غير محدد'
              : _stageDefectsControllers['مخرطة']!.text,
          'notes': _stageNotesControllers['مخرطة']!.text.isEmpty
              ? 'تحت المعالجة'
              : _stageNotesControllers['مخرطة']!.text,
          'lastUpdate': _stageLastUpdateControllers['مخرطة']!.text.isEmpty
              ? 'غير متوفر'
              : _stageLastUpdateControllers['مخرطة']!.text,
        },
        'ميكانيكا': {
          'cost': _stageCostControllers['ميكانيكا']!.text.isEmpty
              ? 400
              : int.parse(_stageCostControllers['ميكانيكا']!.text),
          'defects': _stageDefectsControllers['ميكانيكا']!.text.isEmpty
              ? 'غير محدد'
              : _stageDefectsControllers['ميكانيكا']!.text,
          'notes': _stageNotesControllers['ميكانيكا']!.text.isEmpty
              ? 'تحت الإصلاح'
              : _stageNotesControllers['ميكانيكا']!.text,
          'lastUpdate': _stageLastUpdateControllers['ميكانيكا']!.text.isEmpty
              ? 'غير متوفر'
              : _stageLastUpdateControllers['ميكانيكا']!.text,
        },
        'لحام': {
          'cost': _stageCostControllers['لحام']!.text.isEmpty
              ? 200
              : int.parse(_stageCostControllers['لحام']!.text),
          'defects': _stageDefectsControllers['لحام']!.text.isEmpty
              ? 'غير محدد'
              : _stageDefectsControllers['لحام']!.text,
          'notes': _stageNotesControllers['لحام']!.text.isEmpty
              ? 'تحت اللحام'
              : _stageNotesControllers['لحام']!.text,
          'lastUpdate': _stageLastUpdateControllers['لحام']!.text.isEmpty
              ? 'غير متوفر'
              : _stageLastUpdateControllers['لحام']!.text,
        },
        'طلاء': {
          'cost': _stageCostControllers['طلاء']!.text.isEmpty
              ? 150
              : int.parse(_stageCostControllers['طلاء']!.text),
          'defects': _stageDefectsControllers['طلاء']!.text.isEmpty
              ? 'غير محدد'
              : _stageDefectsControllers['طلاء']!.text,
          'notes': _stageNotesControllers['طلاء']!.text.isEmpty
              ? 'تحت الطلاء'
              : _stageNotesControllers['طلاء']!.text,
          'lastUpdate': _stageLastUpdateControllers['طلاء']!.text.isEmpty
              ? 'غير متوفر'
              : _stageLastUpdateControllers['طلاء']!.text,
        },
        'تسليم': {
          'cost': _stageCostControllers['تسليم']!.text.isEmpty
              ? 100
              : int.parse(_stageCostControllers['تسليم']!.text),
          'defects': _stageDefectsControllers['تسليم']!.text.isEmpty
              ? 'غير محدد'
              : _stageDefectsControllers['تسليم']!.text,
          'notes': _stageNotesControllers['تسليم']!.text.isEmpty
              ? 'جاهز للتسليم'
              : _stageNotesControllers['تسليم']!.text,
          'lastUpdate': _stageLastUpdateControllers['تسليم']!.text.isEmpty
              ? 'غير متوفر'
              : _stageLastUpdateControllers['تسليم']!.text,
        },
      },
    };

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.successMotorAdded),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        animation: CurvedAnimation(
          parent: AnimationController(
            vsync: this,
            duration: const Duration(milliseconds: 500),
          )..forward(),
          curve: Curves.easeInOut,
        ),
      ),
    );

    _motorIdController.clear();
    _ownerController.clear();
    _statusController.clear();
    _currentStageController.clear();
    _stageCostControllers.forEach((_, controller) => controller.clear());
    _stageDefectsControllers.forEach((_, controller) => controller.clear());
    _stageNotesControllers.forEach((_, controller) => controller.clear());
    _stageLastUpdateControllers.forEach((_, controller) => controller.clear());
    setState(() {});
  }

  void _updateMotor(String motorId) {
    final status = _statusController.text.trim();
    final currentStage = _currentStageController.text.trim().isEmpty
        ? motorDatabase[motorId]!['currentStage']
        : _currentStageController.text.trim();

    if (motorDatabase.containsKey(motorId)) {
      motorDatabase[motorId]!['status'] =
          status.isEmpty ? motorDatabase[motorId]!['status'] : status;
      motorDatabase[motorId]!['lastUpdate'] =
          DateTime.now().toString().substring(0, 10);
      motorDatabase[motorId]!['currentStage'] = currentStage;
      for (var stage in [
        'استقبال',
        'فحص',
        'مخرطة',
        'ميكانيكا',
        'لحام',
        'طلاء',
        'تسليم'
      ]) {
        motorDatabase[motorId]!['stages'][stage]['cost'] =
            _stageCostControllers[stage]!.text.isEmpty
                ? motorDatabase[motorId]!['stages'][stage]['cost']
                : int.parse(_stageCostControllers[stage]!.text);
        motorDatabase[motorId]!['stages'][stage]['defects'] =
            _stageDefectsControllers[stage]!.text.isEmpty
                ? motorDatabase[motorId]!['stages'][stage]['defects']
                : _stageDefectsControllers[stage]!.text;
        motorDatabase[motorId]!['stages'][stage]['notes'] =
            _stageNotesControllers[stage]!.text.isEmpty
                ? motorDatabase[motorId]!['stages'][stage]['notes']
                : _stageNotesControllers[stage]!.text;
        motorDatabase[motorId]!['stages'][stage]['lastUpdate'] =
            _stageLastUpdateControllers[stage]!.text.isEmpty
                ? motorDatabase[motorId]!['stages'][stage]['lastUpdate']
                : _stageLastUpdateControllers[stage]!.text;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.successMotorUpdated),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          animation: CurvedAnimation(
            parent: AnimationController(
              vsync: this,
              duration: const Duration(milliseconds: 500),
            )..forward(),
            curve: Curves.easeInOut,
          ),
        ),
      );
      setState(() {});
    }
  }

  void _deleteMotor(String motorId) {
    if (motorDatabase.containsKey(motorId)) {
      motorDatabase.remove(motorId);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.successMotorDeleted),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          animation: CurvedAnimation(
            parent: AnimationController(
              vsync: this,
              duration: const Duration(milliseconds: 500),
            )..forward(),
            curve: Curves.easeInOut,
          ),
        ),
      );
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.adminPanel),
        backgroundColor: Colors.green[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // إضافة موتور
              Text(
                AppLocalizations.of(context)!.addMotor,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _motorIdController,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.motorId,
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.directions_car),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _ownerController,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.email,
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.email),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _statusController,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.status,
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.info),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _currentStageController,
                decoration: InputDecoration(
                  labelText: 'المرحلة الحالية',
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.stairs),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'تفاصيل المراحل',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              for (var stage in [
                'استقبال',
                'فحص',
                'مخرطة',
                'ميكانيكا',
                'لحام',
                'طلاء',
                'تسليم'
              ])
                ExpansionTile(
                  title: Text(stage),
                  children: [
                    TextField(
                      controller: _stageCostControllers[stage],
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.cost,
                        border: const OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _stageDefectsControllers[stage],
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.defects,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _stageNotesControllers[stage],
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.notes,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _stageLastUpdateControllers[stage],
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.lastUpdate,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _addMotor,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[600],
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(AppLocalizations.of(context)!.addMotor),
              ),
              const SizedBox(height: 20),
              // الموتورات الحالية
              Text(
                AppLocalizations.of(context)!.currentMotors,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: motorDatabase.length,
                itemBuilder: (context, index) {
                  final motorId = motorDatabase.keys.elementAt(index);
                  final motor = motorDatabase[motorId]!;
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading:
                          const Icon(Icons.directions_car, color: Colors.green),
                      title: Text(motorId),
                      subtitle: Text(
                        '${AppLocalizations.of(context)!.status}: ${motor['status']}\n${AppLocalizations.of(context)!.lastUpdate}: ${motor['lastUpdate']}\nالمرحلة الحالية: ${motor['currentStage']}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () {
                              _statusController.text = motor['status'];
                              _currentStageController.text =
                                  motor['currentStage'];
                              for (var stage in [
                                'استقبال',
                                'فحص',
                                'مخرطة',
                                'ميكانيكا',
                                'لحام',
                                'طلاء',
                                'تسليم'
                              ]) {
                                _stageCostControllers[stage]!.text =
                                    motor['stages'][stage]['cost'].toString();
                                _stageDefectsControllers[stage]!.text =
                                    motor['stages'][stage]['defects'];
                                _stageNotesControllers[stage]!.text =
                                    motor['stages'][stage]['notes'];
                                _stageLastUpdateControllers[stage]!.text =
                                    motor['stages'][stage]['lastUpdate'];
                              }
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text(
                                      '${AppLocalizations.of(context)!.adminPanel} - تعديل $motorId'),
                                  content: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        TextField(
                                          controller: _statusController,
                                          decoration: InputDecoration(
                                            labelText:
                                                AppLocalizations.of(context)!
                                                    .status,
                                            border: const OutlineInputBorder(),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        TextField(
                                          controller: _currentStageController,
                                          decoration: InputDecoration(
                                            labelText: 'المرحلة الحالية',
                                            border: const OutlineInputBorder(),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        for (var stage in [
                                          'استقبال',
                                          'فحص',
                                          'مخرطة',
                                          'ميكانيكا',
                                          'لحام',
                                          'طلاء',
                                          'تسليم'
                                        ])
                                          ExpansionTile(
                                            title: Text(stage),
                                            children: [
                                              TextField(
                                                controller:
                                                    _stageCostControllers[
                                                        stage],
                                                decoration: InputDecoration(
                                                  labelText:
                                                      AppLocalizations.of(
                                                              context)!
                                                          .cost,
                                                  border:
                                                      const OutlineInputBorder(),
                                                ),
                                                keyboardType:
                                                    TextInputType.number,
                                              ),
                                              const SizedBox(height: 8),
                                              TextField(
                                                controller:
                                                    _stageDefectsControllers[
                                                        stage],
                                                decoration: InputDecoration(
                                                  labelText:
                                                      AppLocalizations.of(
                                                              context)!
                                                          .defects,
                                                  border:
                                                      const OutlineInputBorder(),
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              TextField(
                                                controller:
                                                    _stageNotesControllers[
                                                        stage],
                                                decoration: InputDecoration(
                                                  labelText:
                                                      AppLocalizations.of(
                                                              context)!
                                                          .notes,
                                                  border:
                                                      const OutlineInputBorder(),
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              TextField(
                                                controller:
                                                    _stageLastUpdateControllers[
                                                        stage],
                                                decoration: InputDecoration(
                                                  labelText:
                                                      AppLocalizations.of(
                                                              context)!
                                                          .lastUpdate,
                                                  border:
                                                      const OutlineInputBorder(),
                                                ),
                                              ),
                                            ],
                                          ),
                                      ],
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text(
                                          AppLocalizations.of(context)!.close),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        _updateMotor(motorId);
                                        Navigator.pop(context);
                                      },
                                      child: Text(
                                          AppLocalizations.of(context)!.submit),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteMotor(motorId),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              // طلبات خدمة العملاء
              Text(
                AppLocalizations.of(context)!.supportRequests,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: supportRequests.length,
                itemBuilder: (context, index) {
                  final request = supportRequests[index];
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: const Icon(Icons.support, color: Colors.green),
                      title: Text('طلب من: ${request['userEmail']}'),
                      subtitle: Text(
                        'الرسالة: ${request['message']}\nالتاريخ: ${request['date']}',
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _motorIdController.dispose();
    _ownerController.dispose();
    _statusController.dispose();
    _currentStageController.dispose();
    _stageCostControllers.forEach((_, controller) => controller.dispose());
    _stageDefectsControllers.forEach((_, controller) => controller.dispose());
    _stageNotesControllers.forEach((_, controller) => controller.dispose());
    _stageLastUpdateControllers
        .forEach((_, controller) => controller.dispose());
    super.dispose();
  }
}
