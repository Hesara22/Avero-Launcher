import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/services/music_service.dart';

class MusicBar extends ConsumerWidget {
  const MusicBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final musicAsync = ref.watch(musicStreamProvider);
    final musicService = ref.watch(musicServiceProvider);

    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.darkSurface.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: musicAsync.when(
        data: (info) => _buildMusicContent(info, musicService),
        loading: () => _buildNoMusic(),
        error: (_, _) => _buildNoMusic(),
      ),
    );
  }

  Widget _buildMusicContent(MusicInfo info, MusicService service) {
    if (!info.hasTrack) {
      return _buildNoMusic();
    }

    return Row(
      children: [
        // Album art placeholder
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.darkCard,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.music_note,
            color: AppColors.primary,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),

        // Track info
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                info.title ?? '',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (info.artist != null)
                Text(
                  info.artist!,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),

        // Controls
        _MusicButton(
          icon: Icons.skip_previous,
          onTap: service.previous,
        ),
        const SizedBox(width: 4),
        _MusicButton(
          icon: info.isPlaying ? Icons.pause : Icons.play_arrow,
          onTap: info.isPlaying ? service.pause : service.play,
          size: 40,
        ),
        const SizedBox(width: 4),
        _MusicButton(
          icon: Icons.skip_next,
          onTap: service.next,
        ),
      ],
    );
  }

  Widget _buildNoMusic() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.music_off, color: AppColors.textSecondary, size: 20),
        SizedBox(width: 8),
        Text(
          'No music playing',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
      ],
    );
  }
}

class _MusicButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;

  const _MusicButton({
    required this.icon,
    required this.onTap,
    this.size = 36,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppConstants.minTouchTarget,
      height: AppConstants.minTouchTarget,
      child: IconButton(
        icon: Icon(icon, color: AppColors.textPrimary, size: size * 0.65),
        onPressed: onTap,
        padding: EdgeInsets.zero,
      ),
    );
  }
}
