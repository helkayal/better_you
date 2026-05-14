import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../domain/entities/habit.dart';
import '../cubit/habits_cubit.dart';
import '../widgets/add_habit/add_habit_app_bar.dart';
import '../widgets/add_habit/add_habit_form.dart';
import '../widgets/delete_habit_dialog.dart';
import 'habit_form_helpers.dart';
import 'habit_form_state.dart';
import 'notification_permission_helper.dart';

class AddHabitView extends StatefulWidget {
  const AddHabitView({super.key, this.habit});
  final Habit? habit;
  @override
  State<AddHabitView> createState() => _AddHabitViewState();
}

class _AddHabitViewState extends State<AddHabitView> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final descController = TextEditingController();
  late HabitFormState _form;
  bool _defaultUnitSet = false;
  String? _nameError;

  bool get _isEditing => widget.habit != null;

  @override
  void initState() {
    super.initState();
    _form = _isEditing
        ? HabitFormState.fromHabit(widget.habit!)
        : HabitFormState.fromNew();
    if (_isEditing) {
      nameController.text = widget.habit!.name;
      descController.text = widget.habit!.description;
    }
    nameController.addListener(() {
      if (_nameError != null && nameController.text.isNotEmpty) {
        setState(() => _nameError = null);
      }
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_defaultUnitSet) {
      _defaultUnitSet = true;
      if (!_isEditing) _form.targetUnit = AppStrings.actionTimes.tr();
    }
  }

  Future<void> _onReminderToggled(bool v) async {
    if (v) await checkAndShowPermissionDialog(context);
    setState(() => _form.reminderEnabled = v);
  }

  void _save() {
    final valid = validateHabitForm(
      context: context,
      formKey: _formKey,
      form: _form,
      nameController: nameController,
      setNameError: (e) => setState(() => _nameError = e),
    );
    if (!valid) return;
    final habit = buildHabitFromForm(
      original: widget.habit,
      form: _form,
      nameController: nameController,
      descController: descController,
    );
    if (_isEditing) {
      context.read<HabitsCubit>().editHabit(habit);
    } else {
      context.read<HabitsCubit>().createHabit(habit);
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HabitsCubit>();
    return Scaffold(
      appBar: AddHabitAppBar(
        isEditing: _isEditing,
        onSave: _save,
        onDelete: _isEditing
            ? () => showDeleteHabitDialog(
                context: context,
                habit: widget.habit!,
                cubit: cubit,
                popCount: 2,
              )
            : null,
      ),
      body: AddHabitForm(
        formKey: _formKey,
        colorValue: _form.colorValue,
        icon: _form.icon,
        trackType: _form.trackType,
        targetValue: _form.targetValue,
        targetUnit: _form.targetUnit,
        repeatType: _form.repeatType,
        activeDays: _form.activeDays,
        monthlyDays: _form.monthlyDays,
        reminderEnabled: _form.reminderEnabled,
        reminderTime: _form.reminderTime,
        nameController: nameController,
        descController: descController,
        nameError: _nameError,
        onIconSelected: (v) => setState(() => _form.icon = v),
        onColorSelected: (v) => setState(() => _form.colorValue = v),
        onTrackTypeChanged: (v) => setState(() => _form.trackType = v),
        onTargetValueChanged: (v) => setState(() => _form.targetValue = v),
        onTargetUnitChanged: (v) => setState(() => _form.targetUnit = v),
        onRepeatTypeChanged: (v) => setState(() => _form.repeatType = v),
        onActiveDaysChanged: (v) => setState(() => _form.activeDays = v),
        onMonthlyDaysChanged: (v) => setState(() => _form.monthlyDays = v),
        onReminderEnabledChanged: _onReminderToggled,
        onReminderTimeChanged: (v) => setState(() => _form.reminderTime = v),
      ),
    );
  }
}
