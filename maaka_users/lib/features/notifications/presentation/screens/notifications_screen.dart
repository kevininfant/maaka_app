import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/notification_model.dart';
import '../../data/repositories/notification_repository.dart';
import '../bloc/notification_bloc.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationBloc(NotificationRepository())..add(LoadNotifications()),
      child: const NotificationsView(),
    );
  }
}

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight.withOpacity(0.95),
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textMain),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Notifications", style: GoogleFonts.workSans(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textMain)),
        actions: [
          TextButton(
            onPressed: () {
              // TODO: Implement Mark All Read
            },
            child: Text("Mark all read", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: BlocBuilder<NotificationBloc, NotificationState>(
              builder: (context, state) {
                String activeFilter = 'All';
                if (state is NotificationLoaded) {
                  activeFilter = state.activeFilter;
                }
                return Row(
                  children: [
                    _buildFilterChip(context, "All", activeFilter == "All"),
                    _buildFilterChip(context, "Orders", activeFilter == "Orders"),
                    _buildFilterChip(context, "Promotions", activeFilter == "Promotions"),
                    _buildFilterChip(context, "System", activeFilter == "System"),
                  ],
                );
              },
            ),
          ),
        ),
      ),
      body: BlocBuilder<NotificationBloc, NotificationState>(
        builder: (context, state) {
          if (state is NotificationLoading) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primaryGreen));
          } else if (state is NotificationError) {
            return Center(child: Text(state.message));
          } else if (state is NotificationLoaded) {
            if (state.notifications.isEmpty) {
              return Center(child: Text("No notifications found", style: GoogleFonts.workSans(color: Colors.grey)));
            }
            return ListView(
              padding: const EdgeInsets.all(16),
              children: _buildGroupedList(state.notifications),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }

  List<Widget> _buildGroupedList(List<NotificationModel> notifications) {
    // Simple grouping logic for demo purpose. Real app would parse 'time' or have a 'date' field.
    // Here we group by the 'time' string itself or just list them for simplicity as data is mock.
    // Expanding to "New", "Yesterday", "Earlier" based on mock strings.

    final newNotifs = notifications.where((n) => n.time.contains('m') || n.time.contains('h')).toList();
    final yestNotifs = notifications.where((n) => n.time.contains('Yesterday')).toList();
    final earlierNotifs = notifications.where((n) => n.time.contains('d ago')).toList();

    List<Widget> widgets = [];

    if (newNotifs.isNotEmpty) {
      widgets.add(_buildSectionHeader("New"));
      widgets.addAll(newNotifs.map((n) => _buildNotificationCard(n)));
    }
    if (yestNotifs.isNotEmpty) {
      widgets.add(_buildSectionHeader("Yesterday"));
      widgets.addAll(yestNotifs.map((n) => _buildNotificationCard(n)));
    }
    if (earlierNotifs.isNotEmpty) {
      widgets.add(_buildSectionHeader("Earlier"));
      widgets.addAll(earlierNotifs.map((n) => _buildNotificationCard(n)));
    }
    
    return widgets;
  }

  Widget _buildFilterChip(BuildContext context, String label, bool isSelected) {
    return GestureDetector(
      onTap: () {
        context.read<NotificationBloc>().add(FilterNotifications(label));
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryGreen : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: isSelected ? AppColors.primaryGreen : Colors.grey.shade200),
          boxShadow: isSelected ? [BoxShadow(color: AppColors.primaryGreen.withOpacity(0.2), blurRadius: 4, offset: const Offset(0, 2))] : null,
        ),
        child: Text(
          label,
          style: GoogleFonts.workSans(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? Colors.black : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      child: Text(title, style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
    );
  }

  Widget _buildNotificationCard(NotificationModel notification) {
    IconData icon;
    Color iconColor;
    Color iconBg;

    switch (notification.type) {
      case 'order':
        icon = Icons.local_shipping;
        iconColor = AppColors.primaryGreen;
        iconBg = AppColors.primaryGreen.withOpacity(0.2);
        break;
      case 'promotion':
        icon = Icons.local_offer;
        iconColor = Colors.orange.shade700;
        iconBg = Colors.orange.shade100;
        break;
      case 'system':
      default:
        icon = Icons.notifications;
        iconColor = Colors.blue.shade600;
        iconBg = Colors.blue.shade100;
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: notification.isUnread ? AppColors.primaryGreen : Colors.transparent, width: 4)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(12)),
                  child: Icon(icon, color: iconColor),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(notification.title, style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                          Text(notification.time, style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold, color: notification.isUnread ? AppColors.primaryGreen : Colors.grey.shade400)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(notification.description, style: GoogleFonts.workSans(fontSize: 14, color: Colors.grey.shade600, height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
