import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/task_controller.dart';
import '../../models/task_model.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/custom_button.dart';
import '../../utils/app_colors.dart';
import 'add_task_screen.dart';

class TasksScreen extends StatelessWidget {
  final taskController = Get.find<TaskController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tasks',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => Get.to(() => AddTaskScreen()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAllTasksSection(),
            SizedBox(height: 24),
            _buildTodayTasksSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildAllTasksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'All Tasks',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 12),
        Obx(() => ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: taskController.allTasks.length,
          itemBuilder: (context, index) {
            final task = taskController.allTasks[index];
            return _buildTaskCard(task, isAllTasks: true);
          },
        )),
      ],
    );
  }

  Widget _buildTodayTasksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Today\'s Tasks',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            Spacer(),
            _buildFilterButtons(),
          ],
        ),
        SizedBox(height: 12),
        Obx(() {
          final filteredTasks = taskController.getFilteredTodayTasks();
          if (filteredTasks.isEmpty) {
            return GlassCard(
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.task_alt, size: 64, color: Colors.grey[400]),
                    SizedBox(height: 16),
                    Text(
                      'No tasks for today',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          
          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: filteredTasks.length,
            itemBuilder: (context, index) {
              final task = filteredTasks[index];
              return _buildExpandableTaskCard(task);
            },
          );
        }),
      ],
    );
  }

  Widget _buildFilterButtons() {
    return Obx(() => Row(
      children: ['All', 'Completed', 'Pending'].map((filter) {
        final isSelected = taskController.selectedFilter.value == filter;
        return Padding(
          padding: EdgeInsets.only(left: 8),
          child: FilterChip(
            label: Text(filter),
            selected: isSelected,
            onSelected: (selected) {
              taskController.selectedFilter.value = filter;
            },
            selectedColor: AppColors.primary.withOpacity(0.2),
            checkmarkColor: AppColors.primary,
          ),
        );
      }).toList(),
    ));
  }

  Widget _buildTaskCard(Task task, {bool isAllTasks = false}) {
    return GlassCard(
      margin: EdgeInsets.only(bottom: 12),
      onTap: isAllTasks ? () => taskController.moveToToday(task) : null,
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: _getPriorityColor(task.priority),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (task.description.isNotEmpty) ...[
                  SizedBox(height: 4),
                  Text(
                    task.description,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (isAllTasks)
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
        ],
      ),
    );
  }

  Widget _buildExpandableTaskCard(Task task) {
    return GlassCard(
      margin: EdgeInsets.only(bottom: 12),
      child: Theme(
        data: Theme.of(Get.context!).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: _getPriorityColor(task.priority),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          title: Text(
            task.title,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              decoration: task.status == TaskStatus.completed 
                  ? TextDecoration.lineThrough 
                  : null,
            ),
          ),
          subtitle: task.description.isNotEmpty
              ? Text(
                  task.description,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                )
              : null,
          trailing: Icon(
            task.status == TaskStatus.completed 
                ? Icons.check_circle 
                : Icons.radio_button_unchecked,
            color: task.status == TaskStatus.completed 
                ? AppColors.success 
                : Colors.grey[400],
          ),
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: _buildTaskActions(task),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskActions(Task task) {
    final commentController = TextEditingController(text: task.comment ?? '');
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: commentController,
          decoration: InputDecoration(
            labelText: 'Completion Comment',
            hintText: 'Add a comment about task completion...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          maxLines: 3,
        ),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: CustomButton(
                text: task.status == TaskStatus.completed ? 'Mark Pending' : 'Mark Completed',
                onPressed: () {
                  taskController.toggleTaskStatus(task, commentController.text);
                },
                color: task.status == TaskStatus.completed 
                    ? AppColors.warning 
                    : AppColors.success,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Color _getPriorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.low:
        return AppColors.lowPriority;
      case TaskPriority.medium:
        return AppColors.mediumPriority;
      case TaskPriority.high:
        return AppColors.highPriority;
    }
  }
}
