import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/localization/l10n_extensions.dart';
import '../cubit/notification_cubit.dart';
import '../cubit/notification_state.dart';

/// AppBar bell icon with live unread badge that opens the notifications inbox.
class NotificationBellButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const NotificationBellButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    NotificationCubit? cubit;
    try {
      cubit = context.watch<NotificationCubit?>();
    } catch (_) {
      cubit = null;
    }

    if (cubit == null) {
      return _buildButton(context, unreadCount: 0);
    }

    return BlocBuilder<NotificationCubit, NotificationState>(
      bloc: cubit,
      buildWhen: (prev, curr) => prev.unreadCount != curr.unreadCount,
      builder: (context, state) {
        return _buildButton(context, unreadCount: state.unreadCount);
      },
    );
  }

  Widget _buildButton(BuildContext context, {required int unreadCount}) {
    final badgeText = unreadCount > 99 ? '99+' : unreadCount.toString();

    return IconButton(
      key: const Key('notification_bell_button'),
      tooltip: context.l10n.notifications,
      onPressed: onPressed ?? () => context.push(AppRoutes.notifications),
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          const Icon(
            Icons.notifications_outlined,
            color: AppColors.textCharcoal,
            size: 22,
          ),
          if (unreadCount > 0)
            PositionedDirectional(
              top: -5,
              end: -6,
              child: Container(
                key: const Key('notification_unread_badge'),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                decoration: BoxDecoration(
                  color: AppColors.secondaryCoral,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.surfaceWhite, width: 1.5),
                ),
                alignment: Alignment.center,
                child: Text(
                  badgeText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    height: 1.0,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
