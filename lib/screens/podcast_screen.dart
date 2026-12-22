import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';

class PodcastScreen extends StatefulWidget {
  const PodcastScreen({super.key});

  @override
  State<PodcastScreen> createState() => _PodcastScreenState();
}

class _PodcastScreenState extends State<PodcastScreen> {
  String _selectedCategory = 'All';
  int? _openingIndex;

  static const List<String> _categories = <String>[
    'All',
    'Meditation',
    'Breathing',
    'Sleep Stories',
    'Mindfulness',
  ];

  static const List<_PodcastEpisode> _episodes = <_PodcastEpisode>[
    // ── Meditation ──
    _PodcastEpisode(
      title: '10 Minute Mindfulness Meditation',
      speaker: 'Meditation Mountain',
      category: 'Meditation',
      durationLabel: '10 min',
      spotifyUrl: 'https://open.spotify.com/episode/31Ix8qF2oBF0YYHIWf02K5?si=815d78897a2241eb',
    ),
    _PodcastEpisode(
      title: '10 Minute Guided Meditation for Stress, Anxiety, or Worry',
      speaker: 'A Zen Mind Guided Meditations',
      category: 'Meditation',
      durationLabel: '10 min',
      spotifyUrl: 'https://open.spotify.com/episode/0Jx4BoJrC7nZLaMdQyyTXj?si=62a6baad4fee4b6e',
    ),
    _PodcastEpisode(
      title: 'Guided Morning Meditation for Productivity',
      speaker: 'Wake Me Up: Morning Positivity',
      category: 'Meditation',
      durationLabel: '10 min',
      spotifyUrl: 'https://open.spotify.com/episode/2eYdHxBnpyPGDjIxwV6QKe?si=dd0a5ce0083f4e40',
    ),

    // ── Breathing ──
    _PodcastEpisode(
      title: 'Box-Breathing Meditation',
      speaker: 'Sleepy Cat Meditations',
      category: 'Breathing',
      durationLabel: '10 min',
      spotifyUrl: 'https://open.spotify.com/episode/5AJa1A8q2sNq1ClZxivig8?si=7bc8fe363e674ea9',
    ),
    _PodcastEpisode(
      title: 'Deep Breathing for Anxiety and Stress',
      speaker: 'A Zen Mind Guided Meditations',
      category: 'Breathing',
      durationLabel: 'Short',
      spotifyUrl: 'https://open.spotify.com/episode/07O4wv4BBg8klUPAE1kUPK?si=c8770cfa8915405a',
    ),
    _PodcastEpisode(
      title: 'Guided Box Breathing 10 Minute Meditation',
      speaker: 'Wake Me Up: Morning Positivity',
      category: 'Breathing',
      durationLabel: '10 min',
      spotifyUrl: 'https://open.spotify.com/episode/2pSWxdkRo6AV3Jwabecwhv?si=5d29d7a844534824',
    ),

    // ── Sleep Stories ──
    _PodcastEpisode(
      title: 'Sleepy Stories: To Help You Sleep',
      speaker: 'Sleepy Studios',
      category: 'Sleep Stories',
      durationLabel: 'Podcast',
      spotifyUrl: 'https://open.spotify.com/episode/4PRUja78q0UYtnytjugFDt?si=40264d8036294f5e',
    ),
    _PodcastEpisode(
      title: 'Nothing Much Happens',
      speaker: 'Wellness Loud',
      category: 'Sleep Stories',
      durationLabel: 'Podcast',
      spotifyUrl: 'https://open.spotify.com/episode/2T1BmaJyVPApK5ec2Phl7r?si=07e0ed999c2c4069',
    ),
    _PodcastEpisode(
      title: 'Drift Off: Bedtime Stories for Adults',
      speaker: 'Joanne D Amico',
      category: 'Sleep Stories',
      durationLabel: 'Podcast',
      spotifyUrl: 'https://open.spotify.com/episode/0hiHKsEYjniMzkS69uaQ9I?si=63645370f61a4c64',
    ),

    // ── Mindfulness ──
    _PodcastEpisode(
      title: 'A 10-Minute Full Body Scan Meditation',
      speaker: 'Meditation Mountain',
      category: 'Mindfulness',
      durationLabel: '10 min',
      spotifyUrl: 'https://open.spotify.com/episode/4jLSJi90eErwoH0VblcaT7?si=0af1cfc3c86f472e',
    ),
    _PodcastEpisode(
      title: 'Body Scan Meditation for Sleep',
      speaker: 'Sleep Cove',
      category: 'Mindfulness',
      durationLabel: 'Sleep',
      spotifyUrl: 'https://open.spotify.com/episode/61FWrm8rmdQbhRansGhT6z?si=e11972c8ffac46ba',
    ),
    _PodcastEpisode(
      title: '3-Minute Body Scan Meditation',
      speaker: 'Mindful Meditations',
      category: 'Mindfulness',
      durationLabel: '3 min',
      spotifyUrl: 'https://open.spotify.com/episode/7sgiq0Hr4ldzrg9XNxnPLy?si=dc18777eebdf4120',
    ),
  ];

  List<_PodcastEpisode> get _filteredEpisodes {
    if (_selectedCategory == 'All') return _episodes;
    return _episodes
        .where((episode) => episode.category == _selectedCategory)
        .toList(growable: false);
  }

  Future<void> _openPodcastOnSpotify(_PodcastEpisode episode) async {
    final index = _episodes.indexOf(episode);

    if (episode.spotifyUrl.trim().isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Spotify link for "${episode.title}" is not added yet.',
            style: AppTypography.body(color: Colors.white),
          ),
          backgroundColor: AppColors.warmCoral,
          duration: const Duration(seconds: 3),
        ),
      );
      return;
    }

    setState(() => _openingIndex = index);

    try {
      final url = Uri.parse(episode.spotifyUrl.trim());
      final opened = await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );

      if (!opened && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Could not open Spotify.',
              style: AppTypography.body(color: Colors.white),
            ),
            backgroundColor: AppColors.warmCoral,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Invalid Spotify link.',
            style: AppTypography.body(color: Colors.white),
          ),
          backgroundColor: AppColors.warmCoral,
          duration: const Duration(seconds: 3),
        ),
      );
    } finally {
      if (mounted) setState(() => _openingIndex = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: AppColors.bgGradient(context),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: <Widget>[
              _buildTopBar(context),
              _buildCategoryChips(context),
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  itemCount: _filteredEpisodes.length,
                  itemBuilder: (context, index) {
                    final episode = _filteredEpisodes[index];
                    return _buildEpisodeCard(context, episode);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: <Widget>[
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.softIndigo.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                color: AppColors.softIndigo,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Podcast',
              style: AppTypography.sectionHeadingC(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category == _selectedCategory;

          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = category),
            child: AnimatedContainer(
              duration: AppTheme.fadeInDuration,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.softIndigo.withValues(alpha: 0.16)
                    : AppColors.card(context),
                borderRadius: BorderRadius.circular(AppTheme.radiusButton),
                border: Border.all(
                  color: isSelected
                      ? AppColors.softIndigo.withValues(alpha: 0.45)
                      : AppColors.dividerColor(context),
                ),
              ),
              child: Center(
                child: Text(
                  category,
                  style: AppTypography.caption(
                    color: isSelected
                        ? AppColors.softIndigo
                        : AppColors.secondary(context),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEpisodeCard(BuildContext context, _PodcastEpisode episode) {
    final index = _episodes.indexOf(episode);
    final isOpening = _openingIndex == index;
    final hasSpotifyUrl = episode.spotifyUrl.trim().isNotEmpty;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        border: Border.all(
          color: hasSpotifyUrl
              ? AppColors.softIndigo.withValues(alpha: 0.30)
              : AppColors.cardBorder(context),
          width: 1,
        ),
        boxShadow: AppColors.cardShadow(context),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.softIndigo.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.podcasts_rounded,
              color: AppColors.softIndigo,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  episode.title,
                  style: AppTypography.uiLabelC(context),
                ),
                const SizedBox(height: 2),
                Text(
                  '${episode.speaker}  -  ${episode.durationLabel}',
                  style: AppTypography.captionC(context),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: isOpening ? null : () => _openPodcastOnSpotify(episode),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.softIndigo.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: isOpening
                  ? Padding(
                      padding: const EdgeInsets.all(10),
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.softIndigo.withValues(alpha: 0.9),
                      ),
                    )
                  : Icon(
                      hasSpotifyUrl
                          ? Icons.open_in_new_rounded
                          : Icons.link_off_rounded,
                      color: hasSpotifyUrl
                          ? AppColors.softIndigo
                          : AppColors.secondary(context),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PodcastEpisode {
  final String title;
  final String speaker;
  final String category;
  final String durationLabel;
  final String spotifyUrl;

  const _PodcastEpisode({
    required this.title,
    required this.speaker,
    required this.category,
    required this.durationLabel,
    required this.spotifyUrl,
  });
}
