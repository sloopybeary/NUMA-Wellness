import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/app_navigation_service.dart';
import '../services/auth_service.dart';
import '../services/database_service.dart';
import '../services/user_preferences_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';

/// Music Screen - mood-aware playlist companion with language-first organization.
class MusicScreen extends StatefulWidget {
  const MusicScreen({super.key});

  @override
  State<MusicScreen> createState() => _MusicScreenState();
}

class _MusicScreenState extends State<MusicScreen> {
  String? _recommendation;
  String? _selectedLanguage; // Language-first approach

  List<String> get _selectedLanguages =>
      UserPreferencesService().musicLanguages;

  static const List<Map<String, dynamic>> _playlists = [
    // ── English ──
    {
      'title': 'Feel Good English',
      'mood': 'Happy',
      'language': 'English',
      'icon': Icons.sentiment_very_satisfied_rounded,
      'color': AppColors.warmCoral,
      'description': 'Instant mood lift, every time.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Uptown Funk', 'artist': 'Bruno Mars', 'spotifyUrl': 'https://open.spotify.com/track/32OlwWuMpZ6b0aN2RZOeMS?si=4a2dbbd72e1f4fd5'},
        {'title': "Can't Stop the Feeling", 'artist': 'Justin Timberlake', 'spotifyUrl': 'https://open.spotify.com/track/6JV2JOEocMgcZxYSZelKcc?si=8a2a5ebcd86e42bd'},
        {'title': 'Shake It Off', 'artist': 'Taylor Swift', 'spotifyUrl': 'https://open.spotify.com/track/3pv7Q5v2dpdefwdWIvE7yH?si=7fe6d0857fbf41ca'},
      ],
    },
    {
      'title': 'Calm English',
      'mood': 'Calm',
      'language': 'English',
      'icon': Icons.spa_outlined,
      'color': AppColors.sageGreen,
      'description': 'Breathe easy with soft melodies.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Weightless', 'artist': 'Marconi Union', 'spotifyUrl': 'https://open.spotify.com/track/6kkwzB6hXLIONkEk9JciA6?si=e8ec7b7d854a4dc4'},
        {'title': 'Ocean Eyes', 'artist': 'Billie Eilish', 'spotifyUrl': 'https://open.spotify.com/track/7hDVYcQq6MxkdJGweuCtl9?si=b23dcaa3df1b4eed'},
        {'title': 'Breathe Me', 'artist': 'Sia', 'spotifyUrl': 'https://open.spotify.com/track/7jqzZyJJLrpkRFYGpkqSK6?si=d8a5bcfd284d4f35'},
      ],
    },
    {
      'title': 'Healing English',
      'mood': 'Healing',
      'language': 'English',
      'icon': Icons.healing_outlined,
      'color': AppColors.orangeE2814d,
      'description': 'Music that heals and empowers.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Fix You', 'artist': 'Coldplay', 'spotifyUrl': 'https://open.spotify.com/track/7LVHVU3tWfcxj5aiPFEW4Q?si=57f3c832e06a40ca'},
        {'title': 'Let It Be', 'artist': 'The Beatles', 'spotifyUrl': 'https://open.spotify.com/track/7iN1s7xHE4ifF5povM6A48?si=f1321d3607b6454a'},
        {'title': 'Vienna', 'artist': 'Billy Joel', 'spotifyUrl': 'https://open.spotify.com/track/4U45aEWtQhrm8A5mxPaFZ7?si=643537a4a209477f'},
      ],
    },
    {
      'title': 'Focus English',
      'mood': 'Focus',
      'language': 'English',
      'icon': Icons.center_focus_strong_outlined,
      'color': AppColors.softIndigo,
      'description': 'Ambient and cinematic for deep work.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Intro', 'artist': 'The xx', 'spotifyUrl': 'https://open.spotify.com/track/2usrT8QIbIk9y0NEtQwS4j?si=fb890712c9ac4121'},
        {'title': 'Midnight City', 'artist': 'M83', 'spotifyUrl': 'https://open.spotify.com/track/6GyFP1nfCDB8lbD2bG0Hq9?si=390d95fc8cb14083'},
        {'title': 'River Flows in You', 'artist': 'Yiruma', 'spotifyUrl': 'https://open.spotify.com/track/3xr8COed4nPPn6XWZ0iCGr?si=629ddeaa9dfc4bcb'},
      ],
    },
    // ── Hindi ──
    {
      'title': 'Bollywood Beats',
      'mood': 'Happy',
      'language': 'Hindi',
      'icon': Icons.sentiment_very_satisfied_rounded,
      'color': AppColors.warmCoral,
      'description': 'Bollywood bangers to get you moving.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Badtameez Dil', 'artist': 'Benny Dayal', 'spotifyUrl': 'https://open.spotify.com/track/4eu27jAU2bbnyHUC3G75U8?si=7b2d89ec1ef14e71'},
        {'title': 'Balam Pichkari', 'artist': 'Vishal Dadlani & Shalmali', 'spotifyUrl': 'https://open.spotify.com/track/18e3XXYCv4Tx8uUl1mP3CN?si=f20781ac25a14eb4'},
        {'title': 'London Thumakda', 'artist': 'Labh Janjua & Sonu Kakkar', 'spotifyUrl': 'https://open.spotify.com/track/2qJAzSE6uC94oH2NRoPrGl?si=8c460f1f3dc24910'},
      ],
    },
    {
      'title': 'Hindi Calm',
      'mood': 'Calm',
      'language': 'Hindi',
      'icon': Icons.spa_outlined,
      'color': AppColors.sageGreen,
      'description': 'Soothing Bollywood for quiet moments.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Agar Tum Saath Ho', 'artist': 'Arijit Singh & Alka Yagnik', 'spotifyUrl': 'https://open.spotify.com/track/3hkC9EHFZNQPXrtl8WPHnX?si=a09c064b5357492d'},
        {'title': 'Channa Mereya', 'artist': 'Arijit Singh', 'spotifyUrl': 'https://open.spotify.com/track/0H2iJVgorRR0ZFgRqGUjUM?si=8fae8718256b432d'},
        {'title': 'Kabira', 'artist': 'Arijit Singh & Tochi Raina', 'spotifyUrl': 'https://open.spotify.com/track/4bD9z9qa4qg9BhryvYWB7c?si=aa53a65fd550437e'},
      ],
    },
    {
      'title': 'Hindi Healing',
      'mood': 'Healing',
      'language': 'Hindi',
      'icon': Icons.healing_outlined,
      'color': AppColors.orangeE2814d,
      'description': 'Motivational Hindi anthems.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Kun Faya Kun', 'artist': 'A.R. Rahman & Javed Ali', 'spotifyUrl': 'https://open.spotify.com/track/7F8RNvTQlvbeBLeenycvN6?si=ab696826a27441a0'},
        {'title': 'Chak De India', 'artist': 'Sukhwinder Singh', 'spotifyUrl': 'https://open.spotify.com/track/6D3vmtskO4RbZP3bBIDY3X?si=abfaaaea76d5449e'},
        {'title': 'Dangal Title Track', 'artist': 'Daler Mehndi', 'spotifyUrl': 'https://open.spotify.com/track/3E9sVk9bSgaGXS0yPQeXuY?si=aa1609ce411747bd'},
      ],
    },
    // ── Chinese ──
    {
      'title': 'Chinese Feel Good',
      'mood': 'Happy',
      'language': 'Chinese',
      'icon': Icons.sentiment_very_satisfied_rounded,
      'color': AppColors.warmCoral,
      'description': 'Bright Chinese songs for a lighter mood.',
      'spotifyUrl': '',
      'songs': [
        {'title': '小幸运', 'artist': 'Hebe Tien', 'spotifyUrl': 'https://open.spotify.com/track/1DdVsYOnn2e30dprjh3KoS?si=JwroUz_ISvOMlHIavnsaDg'},
        {'title': '告白气球', 'artist': 'Jay Chou', 'spotifyUrl': 'https://open.spotify.com/track/2tqF9MPNdYdJU70U0ULO23?si=GBSEpPXBTpuockq1IcU6Jw'},
        {'title': '年少有为', 'artist': 'Li Ronghao', 'spotifyUrl': 'https://open.spotify.com/track/6XY80Ofqd8j0SGiEdRLwCp?si=feia-G4MTU-Bm5XHEifggw'},
      ],
    },
    {
      'title': 'Chinese Calm',
      'mood': 'Calm',
      'language': 'Chinese',
      'icon': Icons.spa_outlined,
      'color': AppColors.sageGreen,
      'description': 'Soft Chinese melodies for quiet moments.',
      'spotifyUrl': '',
      'songs': [
        {'title': '修炼爱情', 'artist': 'JJ Lin', 'spotifyUrl': 'https://open.spotify.com/track/101iWa6yaODTI0RWewMK1B?si=Fpe_NYkDTVWIqI0IIXkAGQ'},
        {'title': '演员', 'artist': 'Joker Xue', 'spotifyUrl': 'https://open.spotify.com/track/5Sib99jpYybZAicUMETb3h?si=ESnxG6AaTgyxzlyx7VK0xg'},
        {'title': '说散就散', 'artist': 'JC', 'spotifyUrl': 'https://open.spotify.com/track/2XFrRuy9Gpu4GuYHTNeHiC?si=cBGEmTFQRPeNc8wrZE_32w'},
      ],
    },
    // ── Korean ──
    {
      'title': 'K-Pop Energy',
      'mood': 'Happy',
      'language': 'Korean',
      'icon': Icons.sentiment_very_satisfied_rounded,
      'color': AppColors.warmCoral,
      'description': 'High-energy K-Pop hits.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Dynamite', 'artist': 'BTS', 'spotifyUrl': 'https://open.spotify.com/track/5QDLhrAOJJdNAmCTJ8xMyW?si=qcnEwBVmSjqMsHBAeYvakw'},
        {'title': 'How You Like That', 'artist': 'BLACKPINK', 'spotifyUrl': 'https://open.spotify.com/track/6bvZRLLkBKkmgpBJTTj3QK?si=MJF14gsOQmSccc2x6ysj3Q'},
        {'title': 'Gangnam Style', 'artist': 'PSY', 'spotifyUrl': 'https://open.spotify.com/track/03UrZgTINDqvnUMbbIMhql?si=M0HWj_3sS0GbxTGKDhGtqg'},
      ],
    },
    {
      'title': 'Korean Calm',
      'mood': 'Calm',
      'language': 'Korean',
      'icon': Icons.spa_outlined,
      'color': AppColors.sageGreen,
      'description': 'Soft K-Pop ballads and chill vibes.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Spring Day', 'artist': 'BTS', 'spotifyUrl': 'https://open.spotify.com/track/2j1fFjWHCI9KJSwcuYAOyF?si=_fFKKN89S2yHJlJe1qlyag'},
        {'title': 'Through the Night', 'artist': 'IU', 'spotifyUrl': 'https://open.spotify.com/track/3P3UA61WRQqwCXaoFOTENd?si=coirMDoxSH6da4i_kik1fg'},
        {'title': 'Love Poem', 'artist': 'IU', 'spotifyUrl': 'https://open.spotify.com/track/7HrE6HtYNBbGqp5GmHbFV0?si=RfaWqWVKTLWGf_AH7Wq8Jg'},
      ],
    },
    // ── Japanese ──
    {
      'title': 'J-Pop Vibes',
      'mood': 'Happy',
      'language': 'Japanese',
      'icon': Icons.sentiment_very_satisfied_rounded,
      'color': AppColors.warmCoral,
      'description': 'Energetic J-Pop and anime bangers.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Lemon', 'artist': 'Kenshi Yonezu', 'spotifyUrl': 'https://open.spotify.com/track/7Cd17G3oNQ34OWUwS8ZxfR?si=6b419935499e4650'},
        {'title': 'Pretender', 'artist': 'Official HIGE DANdism', 'spotifyUrl': 'https://open.spotify.com/track/1OBAWkIciXl8rmbKtrp9ZG?si=8d54c50468824294'},
        {'title': 'Gurenge', 'artist': 'LiSA', 'spotifyUrl': 'https://open.spotify.com/track/0nUKU6e9COOCgO5tAUtlST?si=26ceba90f1be47ff'},
      ],
    },
    {
      'title': 'Japanese Calm',
      'mood': 'Calm',
      'language': 'Japanese',
      'icon': Icons.spa_outlined,
      'color': AppColors.sageGreen,
      'description': 'Studio Ghibli and serene Japanese sounds.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Kataware Doki', 'artist': 'RADWIMPS', 'spotifyUrl': 'https://open.spotify.com/track/4WedBZTeFawYCBCgfj36iK?si=ae53a86db1b643ce'},
        {"title": "One Summer's Day", 'artist': 'Joe Hisaishi', 'spotifyUrl': 'https://open.spotify.com/track/3gFQOMoUwlR6aUZj81gCzu?si=2ebdbf6f7c4f4646'},
        {'title': 'Merry-Go-Round of Life', 'artist': 'Joe Hisaishi', 'spotifyUrl': 'https://open.spotify.com/track/39uLYYZytVUwcjgeYLI409?si=edb340f6ff12480d'},
      ],
    },
    // ── Instrumental ──
    {
      'title': 'Classical Focus',
      'mood': 'Focus',
      'language': 'Instrumental',
      'icon': Icons.center_focus_strong_outlined,
      'color': AppColors.softIndigo,
      'description': 'Timeless classical pieces for concentration.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Clair de Lune', 'artist': 'Claude Debussy', 'spotifyUrl': 'https://open.spotify.com/track/1h02Ec6Untejoq0UHAAdMP'},
        {'title': 'Moonlight Sonata', 'artist': 'Ludwig van Beethoven', 'spotifyUrl': 'https://open.spotify.com/track/1j2M5ekufbxpzGYzuorgKt'},
        {'title': 'Gymnop\u00e9die No.1', 'artist': 'Erik Satie', 'spotifyUrl': 'https://open.spotify.com/track/5NGtFXVpXSvwunEIGeviY3?si=acnr1eTtQ0eaYhouPcbIUA'},
      ],
    },
    {
      'title': 'Nature Sounds',
      'mood': 'Calm',
      'language': 'Instrumental',
      'icon': Icons.spa_outlined,
      'color': AppColors.sageGreen,
      'description': 'Immersive nature soundscapes.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Ocean Waves', 'artist': 'Nature Sounds', 'spotifyUrl': 'https://open.spotify.com/track/00IJSFQ8lYK26Z6dLDxXLq?si=v8lbhD92ToGlrBir2q61wQ&rowId=32343133633936333938653064336230&context=spotify%3Aplaylist%3A37i9dQZF1DWV90ZWj21ygB'},
        {'title': 'Rain on Leaves', 'artist': 'Nature Sounds', 'spotifyUrl': 'https://open.spotify.com/track/4snISSBtMjkRIHufaTMfP7?si=Xj_Ebpy2TiaC9WNOUDIp3A&rowId=2b6e148c7bcaee9f'},
        {'title': 'Forest Birds', 'artist': 'Nature Sounds', 'spotifyUrl': 'https://open.spotify.com/track/6sURZokRcztKu6xYfsatXm?si=Pez0ftcYTlK_cmjuazxxNA&context=spotify%3Aplaylist%3A37i9dQZF1DWSR9IJviGbst&rowId=32366263336134333337653034656634'},
      ],
    },
    {
      'title': 'Lo-fi Beats',
      'mood': 'Focus',
      'language': 'Instrumental',
      'icon': Icons.center_focus_strong_outlined,
      'color': AppColors.softIndigo,
      'description': 'Chill lo-fi for study and work.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Snowman', 'artist': 'Lo-fi Beats', 'spotifyUrl': 'https://open.spotify.com/track/0K9g7Spk2zY40WkJRd7Ora?si=CjEtnF-IToKuAICXsIuuyA'},
        {'title': 'Coffee', 'artist': 'Lo-fi Beats', 'spotifyUrl': 'https://open.spotify.com/track/7yzFraT9cokM2IzDPxsW1m?si=8hRZdrxiTeyc3c7V5rCvqg&rowId=36646263663832303138646262623236&context=spotify%3Aplaylist%3A37i9dQZF1DX9RwfGbeGQwP'},
        {'title': 'Daylight', 'artist': 'Lo-fi Beats', 'spotifyUrl': 'https://open.spotify.com/track/4OHQh2akJklgI9bCkmN0Zn?si=xEHMbvfXTA6ZSfQLFEG0zw'},
      ],
    },
    // ── Smart Playlists ──
    {
      'title': 'Daily Reset',
      'mood': 'Happy',
      'language': 'All',
      'icon': Icons.refresh_rounded,
      'color': AppColors.warmCoral,
      'description': 'A multilingual energy boost for your day.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Happy', 'artist': 'Pharrell Williams', 'spotifyUrl': 'https://open.spotify.com/track/60nZcImufyMA1MKQY3dcCH?si=233b9aacaa194e4d'},
        {'title': 'Jangan', 'artist': 'Aziz Harun', 'spotifyUrl': 'https://open.spotify.com/track/2TRFeXP9DIXV1gp5vFvLSD?si=716053a9eb9a4f72'},
        {'title': 'Jangan Jangan', 'artist': 'Wani Kayrie', 'spotifyUrl': 'https://open.spotify.com/track/39nyd63CJHOIlbMTVZwbFx?si=d9f34a661a424f22'},
      ],
    },
    {
      'title': 'Sleep Mode',
      'mood': 'Calm',
      'language': 'All',
      'icon': Icons.nightlight_round,
      'color': AppColors.sageGreen,
      'description': 'Drift off with ambient and slow melodies.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Weightless', 'artist': 'Marconi Union', 'spotifyUrl': 'https://open.spotify.com/track/6kkwzB6hXLIONkEk9JciA6?si=90de9d8c2d0c401e'},
        {'title': 'I Miss You', 'artist': 'Soyou', 'spotifyUrl': 'https://open.spotify.com/track/3SfbB0Y3saMIQnNctxMVhj?si=3d24d95f5fcc4e72'},
        {'title': 'Make It Count', 'artist': 'Chen', 'spotifyUrl': 'https://open.spotify.com/track/6zDfmmeyBbUBti3KhVhiyf?si=7708efb478204707'},
      ],
    },
        {
      'title': 'Focus Mode',
      'mood': 'Focus',
      'language': 'All',
      'icon': Icons.center_focus_strong_outlined,
      'color': AppColors.softIndigo,
      'description': 'Instrumental and lo-fi for deep work.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Clair de Lune', 'artist': 'Johann Debussy', 'spotifyUrl': 'https://open.spotify.com/track/6Er8Fz6fuZNi5cvwQjv1ya?si=46fca5043efc4589'},
        {'title': 'River Flows in You', 'artist': 'Yiruma', 'spotifyUrl': 'https://open.spotify.com/track/3xr8COed4nPPn6XWZ0iCGr?si=0e13e71245514a21'},
        {'title': 'Study Session', 'artist': 'Mellow Fox', 'spotifyUrl': 'https://open.spotify.com/track/1p1f3ht50aBz49MkaUVQjj?si=197f691fbee745d1'},
      ],
    },
    {
      'title': 'Deep Calm',
      'mood': 'Calm',
      'language': 'All',
      'icon': Icons.self_improvement_rounded,
      'color': AppColors.sageGreen,
      'description': 'Meditation soundscapes for inner peace.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Universe', 'artist': 'Thuy', 'spotifyUrl': 'https://open.spotify.com/track/24kdDAmUUDwElZJ9NClVfP?si=5e00da4069bb40e9'},
        {'title': 'Limbo', 'artist': 'Keshi', 'spotifyUrl': 'https://open.spotify.com/track/2bdVgAQgosGUJoViVDNeOV?si=285bb05e012f454a'},
        {'title': 'Slut', 'artist': 'Taylor Swift', 'spotifyUrl': 'https://open.spotify.com/track/71BqAINEnezjQfxE4VuJfq?si=7712c0d804a54a55'},
      ],
    },
    // ── English: Stressed & Sleep ──
    {
      'title': 'Stressed to Calm English',
      'mood': 'Stressed',
      'language': 'English',
      'icon': Icons.bolt_rounded,
      'color': AppColors.warmCoral,
      'description': 'Release tension and ease anxiety.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Let It Be', 'artist': 'The Beatles', 'spotifyUrl': 'https://open.spotify.com/track/7iN1s7xHE4ifF5povM6A48?si=406035e2da4c424f'},
        {'title': 'Skinny Love', 'artist': 'Bon Iver', 'spotifyUrl': 'https://open.spotify.com/track/3B3eOgLJSqPEA0RfboIQVM?si=0e710fabfee24c33'},
        {'title': 'Fix You', 'artist': 'Coldplay', 'spotifyUrl': 'https://open.spotify.com/track/7LVHVU3tWfcxj5aiPFEW4Q?si=c66cbe844b224fd7'},
      ],
    },
    // ── Hindi: Stressed, Sleep, Focus ──
    {
      'title': 'Stressed Hindi',
      'mood': 'Stressed',
      'language': 'Hindi',
      'icon': Icons.bolt_rounded,
      'color': AppColors.warmCoral,
      'description': 'Soothing Hindi tracks for tense moments.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Main Aur Mera Tanhaayi', 'artist': 'Mohit Chauhan', 'spotifyUrl': 'https://open.spotify.com/track/19TpEZ9OGjmgMbc5hzPJg5?si=4d064cc1c1134ced'},
        {'title': 'Gerua', 'artist': 'Pritam', 'spotifyUrl': 'https://open.spotify.com/track/7iLA6PQeQWRjLDHOJgGpj5?si=e802b22f042b4a41'},
        {'title': 'Janam Janam', 'artist': 'Pritam', 'spotifyUrl': 'https://open.spotify.com/track/4km0RUkMMFdx8iDuq36o2w?si=96dd54bad0f04187'},
      ],
    },
    // ── Chinese: Healing, Stressed, Focus, Sleep ──
    {
      'title': 'Chinese Healing',
      'mood': 'Healing',
      'language': 'Chinese',
      'icon': Icons.healing_outlined,
      'color': AppColors.orangeE2814d,
      'description': 'Comforting Chinese songs for healing.',
      'spotifyUrl': '',
      'songs': [
        {'title': '你不是真正的快乐', 'artist': 'Mayday', 'spotifyUrl': 'https://open.spotify.com/track/1XfWRrji6DBo420tz75tNV?si=bqHwki5WRO6PKCFHQM8rgw'},
        {'title': '突然好想你', 'artist': 'Mayday', 'spotifyUrl': 'https://open.spotify.com/track/0IAgufC1FlOg1nZMmRZxRr?si=Cd3Vs0CZR5KvLZbIzv6JBg'},
        {'title': '成全', 'artist': 'Rene Liu', 'spotifyUrl': 'https://open.spotify.com/track/7hkDmlZZub6mic15CPTtFE?si=4pp_SQWuTMa4pfeHYLvQ6A'},
      ],
    },
    {
      'title': 'Chinese Stressed',
      'mood': 'Stressed',
      'language': 'Chinese',
      'icon': Icons.bolt_rounded,
      'color': AppColors.warmCoral,
      'description': 'Soft Chinese songs to release tension.',
      'spotifyUrl': '',
      'songs': [
        {'title': '安静', 'artist': 'Jay Chou', 'spotifyUrl': 'https://open.spotify.com/track/4oSqIlKulWts1oRUIem44V?si=Nxvom6zMTDOleOEYKwap_Q'},
        {'title': '说好的幸福呢', 'artist': 'Jay Chou', 'spotifyUrl': 'https://open.spotify.com/track/4OoExItZJ0jePoCZDbHx4t?si=JM9rKNK8QcCsxHcoDNd8KQ'},
        {'title': '我怀念的', 'artist': 'Stefanie Sun', 'spotifyUrl': 'https://open.spotify.com/track/7z2M7DsEjZjwXBkWG3zd21?si=0u5oz9E6R1-KplLA442W8Q'},
      ],
    },
    // ── Korean: Healing, Stressed, Focus, Sleep ──
    {
      'title': 'Korean Healing',
      'mood': 'Healing',
      'language': 'Korean',
      'icon': Icons.healing_outlined,
      'color': AppColors.orangeE2814d,
      'description': 'Uplifting Korean songs for recovery.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Through the Night', 'artist': 'IU', 'spotifyUrl': 'https://open.spotify.com/track/3P3UA61WRQqwCXaoFOTENd?si=Ck9LXQekSY-6MKG2z0ntOw'},
        {'title': 'Tear', 'artist': 'BTS', 'spotifyUrl': 'https://open.spotify.com/track/3smbno1dKL410vC27M5KOS?si=M68JPG29RGqH_rd2X5K1Ng'},
        {'title': 'Spring Day', 'artist': 'BTS', 'spotifyUrl': 'https://open.spotify.com/track/2j1fFjWHCI9KJSwcuYAOyF?si=XwMNHoYVTU61-NWKcsN8CA'},
      ],
    },
    {
      'title': 'Korean Stressed',
      'mood': 'Stressed',
      'language': 'Korean',
      'icon': Icons.bolt_rounded,
      'color': AppColors.warmCoral,
      'description': 'Soothing Korean tracks for tension relief.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Falling', 'artist': 'IU', 'spotifyUrl': 'https://open.spotify.com/track/4Dr2hJ3EnVh2Aaot6fRwDO?si=RsOZvqNZRc6yiBItVwj1yw'},
        {'title': 'Moonlight', 'artist': 'AKMU', 'spotifyUrl': 'https://open.spotify.com/track/4fkmgDgXHfSi0VFz1wQqRb?si=HPFpuDYCQfSiSoY61EOUdQ'},
        {'title': 'You Were Beautiful', 'artist': 'DAY6', 'spotifyUrl': 'https://open.spotify.com/track/3FR2yqZsG07NhXz7uPyUyC?si=fJaqvXM2TiOGFN6pi_8w4wflu'},
      ],
    },
    // ── Japanese: Healing, Stressed, Focus, Sleep ──
    {
      'title': 'Japanese Healing',
      'mood': 'Healing',
      'language': 'Japanese',
      'icon': Icons.healing_outlined,
      'color': AppColors.orangeE2814d,
      'description': 'Uplifting Japanese songs for recovery.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Sparkle', 'artist': 'RADWIMPS', 'spotifyUrl': 'https://open.spotify.com/track/3A4FRzgve9BjfKbvVXRIFO?si=82836a16d2ff43c8'},
        {'title': 'Nandemonaiya', 'artist': 'RADWIMPS', 'spotifyUrl': 'https://open.spotify.com/track/7dEfa89dZfo6CQPdsgGCF6?si=60843227fe194f66'},
        {'title': 'Hikaru Nara', 'artist': 'Goose House', 'spotifyUrl': 'https://open.spotify.com/track/2BlDX1yfT0ea5wo0vjCKKa?si=99241d1eade04e35'},
      ],
    },
    {
      'title': 'Japanese Stressed',
      'mood': 'Stressed',
      'language': 'Japanese',
      'icon': Icons.bolt_rounded,
      'color': AppColors.warmCoral,
      'description': 'Soothing Japanese for anxiety relief.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Zenzenzense', 'artist': 'RADWIMPS', 'spotifyUrl': 'https://open.spotify.com/track/2DLrgv7HhJanCuD8L9uJLR?si=f4b2de8bbf784b62'},
        {'title': 'Kataware Doki', 'artist': 'RADWIMPS', 'spotifyUrl': 'https://open.spotify.com/track/4WedBZTeFawYCBCgfj36iK?si=eb9018d5206e49c9'},
        {'title': 'Dream Lantern', 'artist': 'RADWIMPS', 'spotifyUrl': 'https://open.spotify.com/track/5mEqD00bdFcsiVd0MfvEeF?si=54ee77105eb54290'},
      ],
    },
    // ── Instrumental: Happy, Healing, Stressed, Sleep ──
    {
      'title': 'Instrumental Happy',
      'mood': 'Happy',
      'language': 'Instrumental',
      'icon': Icons.sentiment_very_satisfied_rounded,
      'color': AppColors.warmCoral,
      'description': 'Uplifting instrumental for good vibes.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Wake Up', 'artist': 'Shawn Mendes Instrumental', 'spotifyUrl': 'https://open.spotify.com/track/3FTyYscjFPwN2eLIKfTALY?si=qpdUxvV_S1utcq0KrSNW8w&rowId=de383ac01263473f'},
        {'title': 'Sunshine', 'artist': 'Lo-fi Beats', 'spotifyUrl': 'https://open.spotify.com/track/0OmaBRV8c530kcaHdTYwvm?si=h55oeKJ1RCmkrOf-8VLhrQ'},
        {'title': 'Happy Day', 'artist': 'Royalty Free Music', 'spotifyUrl': 'https://open.spotify.com/track/5PWVUzDrI6nS9xrxefq5BC?si=pyJi90x0QDGFIUJKjPJ3UQ&rowId=981403c0c6562ed7'},
      ],
    },
    {
      'title': 'Instrumental Healing',
      'mood': 'Healing',
      'language': 'Instrumental',
      'icon': Icons.healing_outlined,
      'color': AppColors.orangeE2814d,
      'description': 'Restorative instrumental for recovery.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Healing Light', 'artist': 'Ambient Masters', 'spotifyUrl': 'https://open.spotify.com/track/0bRktrdDjGhzpmPjxyFnjw'},
        {'title': 'Recovery', 'artist': 'Therapeutic Sounds', 'spotifyUrl': 'https://open.spotify.com/track/2zJp4auB9hCfO2HycXveZY?si=K8xwp5m5SxyDwdVy-LrBEQ'},
        {'title': 'Inner Peace', 'artist': 'Zen Garden', 'spotifyUrl': 'https://open.spotify.com/track/2Iv0LL8Ooli0KskoN3jVFG?si=9JgUa1pWRFigwx45Jj4qjA'},
      ],
    },
    {
      'title': 'Instrumental Stressed',
      'mood': 'Stressed',
      'language': 'Instrumental',
      'icon': Icons.bolt_rounded,
      'color': AppColors.warmCoral,
      'description': 'Calming instrumental to ease anxiety.',
      'spotifyUrl': '',
      'songs': [
        {'title': 'Release', 'artist': 'Ambient Therapy', 'spotifyUrl': 'https://open.spotify.com/track/3aKdoq9b6rXNdED4oTUROo?si=zIvEEvyZRl-eIAvV7NtA9g&context=spotify%3Aplaylist%3A37i9dQZF1DWZqd5JICZI0u&rowId=42434462756d763631496b'},
        {'title': 'Breathe', 'artist': 'Mindful Sounds', 'spotifyUrl': 'https://open.spotify.com/track/6s7er3gM3Zd11AtrkhCSeZ?si=kH2GnhJkRwei_c4TKuka4w&rowId=88c56ff114634c6e'},
        {'title': 'Let Go', 'artist': 'Stress Relief', 'spotifyUrl': 'https://open.spotify.com/track/4lPohVy5bUuORFaoClrd6S?si=aOVH5vHhQh-zUNhSBdTYjg&rowId=38704a756e2b644c5a504d&context=spotify%3Aplaylist%3A37i9dQZF1DX3Ogo9pFvBkY'},
      ],
    },
  ];

  /// Get all unique languages available in playlists
  Set<String> get _availableLanguages =>
      _playlists.map((pl) => pl['language'] as String).toSet();

  /// Get unique moods for a specific language
  List<String> _getMoodsForLanguage(String language) {
    final moods = <String>{};
    for (final pl in _playlists) {
      if (pl['language'] == language) {
        moods.add(pl['mood'] as String);
      }
    }
    // Order moods: Happy, Calm, Healing, Focus, Stressed, Sleep
    const moodOrder = ['Happy', 'Calm', 'Healing', 'Focus', 'Stressed', 'Sleep'];
    return moods
        .where((m) => moodOrder.contains(m))
        .toList()
        .cast<String>();
  }

  /// Get playlists for a specific language and mood
  List<Map<String, dynamic>> _getPlaylistsForLanguageAndMood(
    String language,
    String mood,
  ) {
    return _playlists
        .where((pl) => pl['language'] == language && pl['mood'] == mood)
        .toList();
  }

  /// Count playlists for a language
  int _getPlaylistCountForLanguage(String language) {
    return _playlists.where((pl) => pl['language'] == language).length;
  }

  @override
  void initState() {
    super.initState();
    _recommendation = AppNavigationService().musicRecommendation.value;
    AppNavigationService().musicRecommendation.addListener(_onRecommendation);
    // Set initial language from user preferences or default to first available
    _initializeLanguage();
  }

  void _initializeLanguage() {
    if (_selectedLanguages.isNotEmpty) {
      _selectedLanguage = _selectedLanguages.first;
    } else if (_availableLanguages.isNotEmpty) {
      _selectedLanguage = _availableLanguages.first;
    }
  }

  @override
  void dispose() {
    AppNavigationService().musicRecommendation.removeListener(
      _onRecommendation,
    );
    super.dispose();
  }

  void _onRecommendation() {
    if (!mounted) return;
    setState(() {
      _recommendation = AppNavigationService().musicRecommendation.value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1E2A38), Color(0xFF38546B), Color(0xFF7A8FA8)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                Text(
                  'Sound Space',
                  style: AppTypography.heroHeading(color: Colors.white),
                ),
                const SizedBox(height: 2),
                Text(
                  _selectedLanguage == null
                      ? 'Select your language to get started'
                      : 'Playlists curated for your mood in ${_selectedLanguage!}.',
                  style: AppTypography.subtitle(
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 16),
                if (_recommendation != null) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.amberFdb903.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.amberFdb903.withValues(alpha: 0.55),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.auto_awesome_rounded,
                          size: 18,
                          color: AppColors.amberFdb903,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _recommendation!,
                            style: AppTypography.caption(color: Colors.white),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            AppNavigationService().clearMusicRecommendation();
                            setState(() => _recommendation = null);
                          },
                          child: const Padding(
                            padding: EdgeInsets.all(4),
                            child: Icon(
                              Icons.close_rounded,
                              color: Colors.white70,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Text(
                  'Select Language',
                  style: AppTypography.sectionHeading(color: Colors.white),
                ),
                const SizedBox(height: 12),
                _buildLanguageSelector(),
                if (_selectedLanguage != null) ...[
                  const SizedBox(height: 24),
                  Text(
                    'For Your Mood',
                    style: AppTypography.sectionHeading(color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  _buildMoodSection(),
                ],
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Build language selector with chips showing playlist counts
  Widget _buildLanguageSelector() {
    final available = _availableLanguages.toList()..sort();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          ...available.map((lang) {
            final isSelected = _selectedLanguage == lang;
            final count = _getPlaylistCountForLanguage(lang);
            return GestureDetector(
              onTap: () => setState(() => _selectedLanguage = lang),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.warmCoral.withValues(alpha: 0.3)
                      : Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.warmCoral.withValues(alpha: 0.8)
                        : Colors.white.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      lang,
                      style: AppTypography.uiLabel(
                        color: isSelected ? Colors.white : Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$count playlists',
                      style: AppTypography.caption(
                        color: isSelected
                            ? Colors.white.withValues(alpha: 0.8)
                            : Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().fadeIn(duration: const Duration(milliseconds: 300));
          }),
        ],
      ),
    );
  }

  /// Build mood section with all moods and their playlists for selected language
  Widget _buildMoodSection() {
    if (_selectedLanguage == null) return const SizedBox.shrink();

    final moods = _getMoodsForLanguage(_selectedLanguage!);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...moods.map((mood) {
          final playlists = _getPlaylistsForLanguageAndMood(_selectedLanguage!, mood);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                mood,
                style: AppTypography.uiLabel(color: Colors.white),
              ),
              const SizedBox(height: 8),
              ...playlists.map((pl) => _buildPlaylistCard(pl)),
              const SizedBox(height: 20),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildPlaylistCard(Map<String, dynamic> playlist) {
    final color = playlist['color'] as Color;
    final songs = playlist['songs'] as List;

    return GestureDetector(
      onTap: () => _openPlaylistDetail(playlist),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.25)),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(playlist['icon'] as IconData, color: color, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    playlist['title'] as String,
                    style: AppTypography.uiLabel(color: Colors.white),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${playlist['description']}  \u00b7  ${songs.length} tracks',
                    style: AppTypography.caption(
                      color: Colors.white.withValues(alpha: 0.55),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: Colors.white.withValues(alpha: 0.35),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: const Duration(milliseconds: 300));
  }

  void _openPlaylistDetail(Map<String, dynamic> playlist) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _PlaylistDetailScreen(playlist: playlist),
      ),
    );
  }
}

class _PlaylistDetailScreen extends StatelessWidget {
  final Map<String, dynamic> playlist;

  const _PlaylistDetailScreen({required this.playlist});

  Future<void> _openSongOnSpotify(
    BuildContext context,
    Map<String, dynamic> song,
  ) async {
    final title = song['title'] as String? ?? '';
    final artist = song['artist'] as String? ?? '';

    final user = AuthService().currentUser;

    if (user != null) {
      await DatabaseService().saveListenedSong(
        userId: user.$id,
        title: title,
        artist: artist,
        playlist: playlist['title'] as String,
        mood: playlist['mood'] as String?,
      );
    }

    final spotifyUrl = song['spotifyUrl'] as String?;

    if (spotifyUrl == null || spotifyUrl.trim().isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Spotify link for "$title" is not added yet.'),
          ),
        );
      }
      return;
    }

    final url = Uri.parse(spotifyUrl.trim());

    final opened = await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    );

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open Spotify link.'),
        ),
      );
    }
  }

  Future<void> _openPlaylistOnSpotify(BuildContext context) async {
    final spotifyUrl = playlist['spotifyUrl'] as String?;

    if (spotifyUrl == null || spotifyUrl.trim().isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Spotify playlist link is not added yet.'),
          ),
        );
      }
      return;
    }

    final url = Uri.parse(spotifyUrl.trim());

    final opened = await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    );

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open Spotify playlist.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final songs = playlist['songs'] as List;
    final color = playlist['color'] as Color;

    final playlistUrl = playlist['spotifyUrl'] as String?;
    final hasPlaylistUrl =
        playlistUrl != null && playlistUrl.trim().isNotEmpty;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.ink304057, AppColors.black],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white.withValues(alpha: 0.7),
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            playlist['title'] as String,
                            style: AppTypography.sectionHeading(
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '${songs.length} tracks',
                            style: AppTypography.caption(
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  itemCount: songs.length,
                  itemBuilder: (context, i) {
                    final song = songs[i] as Map<String, dynamic>;

                    final title = song['title'] as String? ?? '';
                    final artist = song['artist'] as String? ?? '';
                    final spotifyUrl = song['spotifyUrl'] as String?;
                    final hasSpotifyUrl =
                        spotifyUrl != null && spotifyUrl.trim().isNotEmpty;

                    return GestureDetector(
                      onTap: () => _openSongOnSpotify(context, song),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(
                            AppTheme.radiusSmall,
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              '${i + 1}',
                              style: AppTypography.caption(
                                color: color.withValues(alpha: 0.75),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    style: AppTypography.uiLabel(
                                      color: Colors.white,
                                    ).copyWith(fontWeight: FontWeight.w400),
                                  ),
                                  Text(
                                    artist,
                                    style: AppTypography.caption(
                                      color: Colors.white.withValues(
                                        alpha: 0.45,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              hasSpotifyUrl
                                  ? Icons.play_circle_fill_rounded
                                  : Icons.link_off_rounded,
                              color: hasSpotifyUrl
                                  ? const Color(0xFF1DB954)
                                  : Colors.white.withValues(alpha: 0.25),
                              size: 24,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: GestureDetector(
                  onTap: () => _openPlaylistOnSpotify(context),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1DB954).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(
                        AppTheme.radiusButton,
                      ),
                      border: Border.all(
                        color: const Color(0xFF1DB954).withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          hasPlaylistUrl
                              ? Icons.music_note_rounded
                              : Icons.link_off_rounded,
                          color: const Color(0xFF1DB954),
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          hasPlaylistUrl
                              ? 'Play on Spotify'
                              : 'Playlist link not added',
                          style: AppTypography.buttonText(
                            color: const Color(0xFF1DB954),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
