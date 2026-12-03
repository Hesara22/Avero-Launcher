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

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.darkSurface.withValues(alpha: 0.9),
            AppColors.darkSurface.withValues(alpha: 0.7),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.darkBorder.withValues(alpha: 0.3),
          width: 0.5,
        ),
      ),
      child: musicAsync.when(
        data: (info) => _buildMusicContent(info, musicService),
        loading: () => _buildNoMusic(),
        error: (_, _) => _buildNoMusic(),
      ),
    );
  }

  Widget _buildMusicContent(MusicInfo info, MusicService service) {
    if (!info.hasTrack) return _buildNoMusic();

    return Row(
      children: [
        // Album art
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primary.withValues(alpha: 0.3),
                AppColors.primaryLight.withValues(alpha: 0.15),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.music_note_rounded, color: AppColors.primary, size: 26),
        ),
        const SizedBox(width: 14),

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
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              if (info.artist != null)
                Text(
                  info.artist!,
                  style: TextStyle(
                    color: AppColors.textSecondary.withValues(alpha: 0.7),
                    fontSize: 12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),

        // Controls with highlight on play/pause
        _MusicButton(icon: Icons.skip_previous_rounded, onTap: service.previous),
        const SizedBox(width: 2),
        _PlayPauseButton(isPlaying: info.isPlaying, onTap: info.isPlaying ? service.pause : service.play),
        const SizedBox(width: 2),
        _MusicButton(icon: Icons.skip_next_rounded, onTap: service.next),
      ],
    );
  }

  Widget _buildNoMusic() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.music_off_rounded, color: AppColors.textSecondary.withValues(alpha: 0.4), size: 20),
        const SizedBox(width: 8),
        Text(
          'No music playing',
          style: TextStyle(color: AppColors.textSecondary.withValues(alpha: 0.4), fontSize: 14),
        ),
      ],
    );
  }
}

class _PlayPauseButton extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback onTap;

  const _PlayPauseButton({required this.isPlaying, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.2),
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.4), width: 1.5),
        ),
        child: Icon(
          isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
          color: AppColors.primary,
          size: 28,
        ),
      ),
    );
  }
}

class _MusicButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _MusicButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppConstants.minTouchTarget,
      height: AppConstants.minTouchTarget,
      child: IconButton(
        icon: Icon(icon, color: AppColors.textSecondary, size: 24),
        onPressed: onTap,
        padding: EdgeInsets.zero,
      ),
    );
  }
}
