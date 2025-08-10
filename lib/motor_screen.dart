import 'package:flutter/material.dart';
import 'package:pps_motor_new/generated/l10n.dart';
import 'package:pps_motor_new/database.dart';

class MotorScreen extends StatefulWidget {
  final Map<String, dynamic> user;
  const MotorScreen({super.key, required this.user});

  @override
  State<MotorScreen> createState() => _MotorScreenState();
}

class _MotorScreenState extends State<MotorScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _motorIdController = TextEditingController();
  String? motorId; // متغير لتخزين رقم الموتور الحالي

  void _trackMotor() {
    setState(() {
      motorId = _motorIdController.text.trim();
      if (motorId!.isEmpty || !motorDatabase.containsKey(motorId)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.motorNotFound),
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
        motorId = null; // إعادة تعيين motorId إذا كان البحث غير صحيح
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isUser = widget.user['role'] == 'user';
    final List<String> stages = [
      'استقبال',
      'فحص',
      'مخرطة',
      'ميكانيكا',
      'لحام',
      'طلاء',
      'تسليم'
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.motorTracking),
        backgroundColor: Colors.green[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _motorIdController,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.motorId,
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.directions_car),
              ),
              onSubmitted: (_) => _trackMotor(),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _trackMotor,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[600],
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Text(AppLocalizations.of(context)!.track),
            ),
            const SizedBox(height: 16),
            if (motorId != null && motorDatabase.containsKey(motorId))
              if (isUser &&
                  motorDatabase[motorId]!['owner'] != widget.user['email'])
                Text(
                  AppLocalizations.of(context)!.accessDenied,
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                )
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: stages.length,
                    itemBuilder: (context, index) {
                      final stage = stages[index];
                      final stageData =
                          motorDatabase[motorId]!['stages'][stage];
                      final isCurrentStage =
                          motorDatabase[motorId]!['currentStage'] == stage;
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          color: isCurrentStage
                              ? Colors.green[600]
                              : (stageData['lastUpdate'] != 'غير متوفر'
                                  ? Colors.blue[600]
                                  : Colors.red[600]),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                stage,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '${AppLocalizations.of(context)!.cost}: ${stageData['cost']}',
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12),
                              ),
                              Text(
                                '${AppLocalizations.of(context)!.defects}: ${stageData['defects']}',
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12),
                              ),
                              Text(
                                '${AppLocalizations.of(context)!.notes}: ${stageData['notes']}',
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12),
                              ),
                              Text(
                                '${AppLocalizations.of(context)!.lastUpdate}: ${stageData['lastUpdate']}',
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _motorIdController.dispose();
    super.dispose();
  }
}
