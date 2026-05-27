# V-GEN AI — Complete Antigravity Prompt & Flutter Project Blueprint
## Source: stitch_v_gen_ai_creator_suite.zip (25 Screens | Full Design System)

---

# ═══════════════════════════════════════════════
# SECTION 1 — ZIP FILE ANALYSIS & SCREEN INVENTORY
# ═══════════════════════════════════════════════

## All 25 Screens Detected in ZIP:

| # | Folder Name | Screen Purpose |
|---|-------------|----------------|
| 1 | splash_screen | App launch branding |
| 2 | onboarding_slide_1 | First-run onboarding |
| 3 | home_dashboard | Main hub with all features |
| 4 | template_library | Browse & use video templates |
| 5 | ai_tools_panel | Bottom sheet: all AI tools |
| 6 | main_video_editor | Core video editing timeline |
| 7 | ai_virtual_production | AI background replacement |
| 8 | viral_prediction_screen | Score your video's viral potential |
| 9 | ai_subject_segmentation | Subject cutout demo |
| 10 | auto_captions_screen | Subtitle generator |
| 11 | environment_picker | Choose virtual backgrounds |
| 12 | inbuilt_font_keyboard | Telugu/Hindi/English fonts |
| 13 | podcast_studio | Record + edit podcast |
| 14 | trending_topics_hashtags | Trends + hashtag hub |
| 15 | monetization_pricing | Plans & subscription |
| 16 | template_marketplace | Creator sell/buy templates |
| 17 | social_media_direct_post | Post to Instagram/YouTube etc. |
| 18 | profile_credits | User profile + reward credits |
| 19 | brand_kit | Business logo/colors/fonts |
| 20 | export_share | Resolution/format export |
| 21 | help_support | Help center |
| 22 | send_feedback | Feedback form |
| 23 | submission_success | Success confirmation state |
| 24 | ai_processing_loading_state | AI task processing loader |
| 25 | refined_video_editor_timeline | Advanced timeline UI |

## Design System (from DESIGN.md):
- **Theme:** Deep Futuristic Dark + Glassmorphism
- **Background:** `#131318` | Surface: `#1F1F25`
- **Primary:** `#A5C8FF` (Electric Blue) | **Primary Container:** `#2792FF`
- **Secondary:** `#D1BCFF` (Violet) | **Tertiary:** `#28DFB5` (Teal AI glow)
- **Font:** Inter (H1: 24/700, H2: 18/600, Body: 14/400, Label: 12/500)
- **Radius:** 12px cards, 8px chips, pill for FAB
- **Elevation:** Luminous 1px borders + backdrop blur (20px) + glow shadows

---

# ═══════════════════════════════════════════════
# SECTION 2 — FLUTTER PROJECT ARCHITECTURE PLAN
# ═══════════════════════════════════════════════

```
vgen_ai/
├── android/                        # Android-specific config
├── ios/                            # iOS (optional)
├── lib/
│   ├── main.dart                   # App entry point
│   ├── app.dart                    # MaterialApp + theme + routing
│   │
│   ├── core/
│   │   ├── theme/
│   │   │   ├── app_colors.dart     # All color tokens from DESIGN.md
│   │   │   ├── app_typography.dart # Inter font styles
│   │   │   ├── app_theme.dart      # ThemeData builder
│   │   │   └── gradients.dart      # AI Pulse gradient + others
│   │   ├── constants/
│   │   │   ├── app_strings.dart    # All UI text strings
│   │   │   ├── app_sizes.dart      # Spacing: xs=4, sm=8, md=16, lg=24
│   │   │   └── app_routes.dart     # Named route constants
│   │   ├── widgets/
│   │   │   ├── vgen_bottom_nav.dart       # 5-tab glassmorphism nav
│   │   │   ├── gradient_button.dart       # Blue-violet gradient button
│   │   │   ├── ai_tool_card.dart          # AI feature card
│   │   │   ├── glass_card.dart            # Glassmorphism card
│   │   │   ├── glow_icon.dart             # Icon with neon glow
│   │   │   ├── credit_badge.dart          # 💎 credits chip
│   │   │   └── loading_shimmer.dart       # Shimmer placeholder
│   │   └── utils/
│   │       ├── extensions.dart     # BuildContext, String extensions
│   │       └── validators.dart     # Form validators
│   │
│   ├── features/
│   │   ├── splash/
│   │   │   └── splash_screen.dart
│   │   │
│   │   ├── onboarding/
│   │   │   ├── onboarding_screen.dart
│   │   │   └── onboarding_page_model.dart
│   │   │
│   │   ├── home/
│   │   │   ├── home_screen.dart
│   │   │   ├── widgets/
│   │   │   │   ├── trending_template_card.dart
│   │   │   │   ├── topic_chip.dart
│   │   │   │   └── hashtag_chip.dart
│   │   │   └── home_controller.dart
│   │   │
│   │   ├── editor/
│   │   │   ├── video_editor_screen.dart
│   │   │   ├── refined_timeline_screen.dart
│   │   │   ├── ai_processing_screen.dart
│   │   │   └── widgets/
│   │   │       ├── video_preview_player.dart
│   │   │       ├── timeline_track.dart
│   │   │       ├── editor_toolbar.dart
│   │   │       └── layer_track_item.dart
│   │   │
│   │   ├── ai_tools/
│   │   │   ├── ai_tools_panel.dart         # Bottom sheet
│   │   │   ├── virtual_production/
│   │   │   │   ├── ai_virtual_production_screen.dart
│   │   │   │   └── environment_picker_screen.dart
│   │   │   ├── segmentation/
│   │   │   │   └── ai_subject_segmentation_screen.dart
│   │   │   ├── captions/
│   │   │   │   └── auto_captions_screen.dart
│   │   │   ├── viral/
│   │   │   │   └── viral_prediction_screen.dart
│   │   │   └── fonts/
│   │   │       └── inbuilt_font_keyboard_screen.dart
│   │   │
│   │   ├── templates/
│   │   │   ├── template_library_screen.dart
│   │   │   ├── template_marketplace_screen.dart
│   │   │   └── widgets/
│   │   │       ├── template_card.dart
│   │   │       └── marketplace_card.dart
│   │   │
│   │   ├── podcast/
│   │   │   └── podcast_studio_screen.dart
│   │   │
│   │   ├── trending/
│   │   │   └── trending_screen.dart
│   │   │
│   │   ├── monetization/
│   │   │   ├── pricing_screen.dart
│   │   │   └── widgets/
│   │   │       └── plan_card.dart
│   │   │
│   │   ├── social/
│   │   │   └── social_post_screen.dart
│   │   │
│   │   ├── profile/
│   │   │   ├── profile_screen.dart
│   │   │   ├── brand_kit_screen.dart
│   │   │   └── credits_section.dart
│   │   │
│   │   ├── export/
│   │   │   └── export_screen.dart
│   │   │
│   │   └── support/
│   │       ├── help_support_screen.dart
│   │       ├── send_feedback_screen.dart
│   │       └── submission_success_screen.dart
│   │
│   └── models/
│       ├── template_model.dart
│       ├── plan_model.dart
│       ├── credit_model.dart
│       └── user_model.dart
│
├── assets/
│   ├── fonts/
│   │   └── Inter/                  # Inter font files
│   ├── images/
│   │   └── onboarding/
│   └── icons/
│
└── pubspec.yaml
```

---

# ═══════════════════════════════════════════════
# SECTION 3 — REQUIRED FLUTTER PACKAGES
# ═══════════════════════════════════════════════

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Navigation
  go_router: ^13.0.0
  
  # State Management
  flutter_riverpod: ^2.5.0
  riverpod_annotation: ^2.3.0
  
  # Video
  video_player: ^2.8.0
  chewie: ^1.7.0
  ffmpeg_kit_flutter: ^6.0.0        # Frame split, export, processing
  
  # UI
  google_fonts: ^6.2.0              # Inter font
  lottie: ^3.1.0                    # Animations (AI processing)
  shimmer: ^3.0.0                   # Loading skeleton
  flutter_animate: ^4.5.0          # Micro-animations
  cached_network_image: ^3.3.0
  fl_chart: ^0.67.0                 # Viral score chart
  
  # Audio
  record: ^5.1.0                    # Podcast recording
  just_audio: ^0.9.36               # Audio playback
  audio_waveforms: ^1.0.5          # Waveform visualizer
  
  # Camera/ML
  camera: ^0.10.5
  google_ml_kit: ^0.18.0           # Subject segmentation base
  
  # Storage & Backend
  firebase_core: ^2.27.0
  firebase_auth: ^4.18.0
  cloud_firestore: ^4.15.0
  firebase_storage: ^11.7.0
  
  # Payments
  razorpay_flutter: ^1.3.6         # ₹ INR payments
  
  # Social Share
  share_plus: ^7.2.1
  
  # Ads
  google_mobile_ads: ^4.0.0
  
  # Misc
  image_picker: ^1.0.7
  permission_handler: ^11.3.0
  path_provider: ^2.1.2
  intl: ^0.19.0
  url_launcher: ^6.2.5
  flutter_svg: ^2.0.10+1
  dotted_border: ^2.1.0            # Upload dashed border
  smooth_page_indicator: ^1.1.0    # Onboarding dots

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.8
  riverpod_generator: ^2.3.9
  flutter_lints: ^3.0.0
```

---

# ═══════════════════════════════════════════════
# SECTION 4 — THE ANTIGRAVITY MASTER PROMPT
# (PASTE THIS DIRECTLY INTO ANTIGRAVITY)
# ═══════════════════════════════════════════════

---

## ╔══════════════════════════════════════════════════╗
## ║       ANTIGRAVITY PROMPT — V-GEN AI APP         ║
## ║   Flutter + Dart | Android | 25 Screens          ║
## ╚══════════════════════════════════════════════════╝

```
BUILD a complete production-ready Flutter Android application called "V-GEN AI" 
— an AI-powered video editing and content creation platform.

I have already designed all 25 screens in Stitch (Google). The zip file 
"stitch_v_gen_ai_creator_suite.zip" contains:
- screen.png (visual reference for each screen)
- code.html (Tailwind/HTML reference code for each screen)
- DESIGN.md (complete design system tokens)

Use these as the pixel-perfect reference. Reproduce every screen exactly as 
designed. Do NOT invent or skip any screen.

════════════════════════════════════════════════
DESIGN SYSTEM — USE THESE TOKENS EVERYWHERE
════════════════════════════════════════════════

COLORS (from DESIGN.md):
  Background:               #131318
  Surface:                  #1F1F25
  Surface Container Low:    #1B1B20
  Surface Container High:   #2A292F
  Surface Container Highest:#35343A
  Primary (Electric Blue):  #A5C8FF
  Primary Container:        #2792FF
  Secondary (Violet):       #D1BCFF
  Secondary Container:      #6800EC
  Tertiary (Teal AI glow):  #28DFB5
  On-Surface:               #E4E1E9
  On-Surface Variant:       #C0C7D6
  Outline:                  #8A919F
  Outline Variant:          #404753
  Error:                    #FFB4AB

AI PULSE GRADIENT: LinearGradient(#2792FF → #6800EC), angle 135°
GLOW EFFECT: BoxShadow(color: #2792FF at 30% opacity, blurRadius: 12)
GLASSMORPHISM: BackdropFilter blur=20, background #1A1A2E at 80% opacity, 
               1px border rgba(255,255,255,0.08)

TYPOGRAPHY (Inter font only):
  H1: 24px, weight 700, letterSpacing -0.02em, lineHeight 32px
  H2: 18px, weight 600, letterSpacing -0.01em, lineHeight 24px
  Body: 14px, weight 400, lineHeight 20px
  Label Small: 12px, weight 500, letterSpacing 0.05em, lineHeight 16px

SPACING: xs=4, sm=8, md=16, lg=24, xl=32 (all in dp)
BORDER RADIUS: Cards=12dp, Chips=8dp, FAB=full pill, Buttons=12dp

════════════════════════════════════════════════
SCREEN 1 — SPLASH SCREEN
════════════════════════════════════════════════
File: features/splash/splash_screen.dart

- Full screen background: #131318
- Center: "V-GEN AI" text in AI Pulse gradient (blue→violet), 
  fontSize 36, fontWeight 900, italic, letterSpacing -0.03em
- Tagline below: "Create. Trend. Go Viral." — color #C0C7D6, fontSize 14
- Animated loading ring below tagline: 
  CircularProgressIndicator with gradient stroke color (blue→violet), 
  strokeWidth 2.5, size 32px
- Subtle particle/star background: 20 randomly placed tiny white dots 
  at 15% opacity using CustomPaint
- After 2.5 seconds → navigate to OnboardingScreen (if first launch) 
  or HomeScreen (if returning user), check SharedPreferences key 
  "onboarding_complete"

════════════════════════════════════════════════
SCREEN 2 — ONBOARDING (3 slides, PageView)
════════════════════════════════════════════════
File: features/onboarding/onboarding_screen.dart

Use PageView with 3 pages. SmoothPageIndicator dots at bottom.

Slide 1 — "Edit Like a Pro":
  Illustration: Lottie animation (video editing motif, blue/violet palette)
  Title: "Edit Like a Pro" — H1, white
  Subtitle: "AI-powered tools at your fingertips" — Body, #C0C7D6

Slide 2 — "Go Viral Instantly":
  Illustration: Lottie animation (trending chart, neon spikes)
  Title: "Go Viral Instantly"
  Subtitle: "Weekly trending templates + viral score predictor"

Slide 3 — "Create Without Limits":
  Illustration: Lottie animation (world map with creator icons)
  Title: "Create Without Limits"
  Subtitle: "Telugu, Hindi, English — made for Indian creators"

Bottom controls on every slide:
  - SmoothPageIndicator dots (active=Primary Blue, inactive=Outline)
  - "Next" button (gradient, full width) → advances page
  - On last slide: "Get Started" button → sets SharedPreferences 
    "onboarding_complete"=true → navigates to HomeScreen
  - "Skip" TextButton top-right → same as Get Started

════════════════════════════════════════════════
SCREEN 3 — HOME DASHBOARD (Main Screen)
════════════════════════════════════════════════
File: features/home/home_screen.dart

This is the ROOT SCREEN with the 5-tab BottomNavigationBar.

TOP APP BAR (glassmorphism, fixed):
  - Left: hamburger menu icon (opens Drawer)
  - Center: "V-GEN AI" gradient text logo
  - Right: search icon, notification bell (with badge dot), CircleAvatar

BOTTOM NAVIGATION BAR (Glassmorphism style):
  5 tabs using NavigationBar widget:
  [🏠 Home] [📋 Templates] [➕ Create] [🎙 Podcast] [👤 Profile]
  - Active tab: Primary Blue icon + blue dot indicator below
  - Background: Surface Container + backdropFilter blur 20
  - Tab "Create" is the FAB-equivalent: larger, gradient pill button

BODY — Home Tab content (SingleChildScrollView):

  SECTION 1 — Hero Banner "🔥 Weekly Trending Templates":
    Horizontal ListView.builder, snap scrolling
    Each card: 
      - Size: 160×285 (9:16 aspect ratio)
      - ClipRRect radius 12
      - Background image (CachedNetworkImage with shimmer placeholder)
      - Gradient overlay: bottom to top, #0E0E13 to transparent
      - Bottom text: play_count + template name
      - "🔥 Trending" badge top-left (if trending=true)
      - Tap → navigates to VideoEditorScreen with template preloaded

  SECTION 2 — "📈 Trending Topics This Week":
    Horizontal wrap of FilterChip widgets
    Each chip: topic name, category color coding
    Examples: "AI Tools 2025", "Telugu Reel Trend", "Wedding Season"
    Tap → navigates to TrendingScreen with filter applied

  SECTION 3 — "# Trending Hashtags":
    Horizontal scrollable Row of hashtag chips (outlined, blue border)
    Examples: #ViralReels #TeluguCreator #AIVideo #SmallBusiness
    Each chip has copy icon — tap copies to clipboard
    "+" icon on each — tap adds to active project

  SECTION 4 — "✨ Quick AI Actions":
    2×2 grid of GestureDetector cards with icon, title, subtitle:
    [🎙 Audio Denoise] [📝 Auto Captions]
    [🔮 Viral Score]   [🌄 Virtual BG]
    Each: surface container card, glow icon, gradient "Try" button

  SECTION 5 — "💎 Pro Features Banner":
    Full-width banner card, gradient background
    "Unlock All AI Tools — ₹199/month" with "Upgrade" button (white)

════════════════════════════════════════════════
SCREEN 4 — TEMPLATE LIBRARY
════════════════════════════════════════════════
File: features/templates/template_library_screen.dart

TOP:
  - SearchBar with hint "Search templates..."
  - Single-select FilterChip row (horizontal scroll):
    [All] [Trending] [Wedding] [Business] [Creator] [Student]

BODY — GridView.builder (2 columns, spacing 12dp):
  Each TemplateCard:
    - AspectRatio 9:16 thumbnail image
    - Template name (H2, white)
    - Viral Score badge: "🔥 87% Viral" (green if >70%, yellow if 50-70%)
    - "🔥 Trending" label if trending
    - "Use Template" filled gradient button (bottom of card)
    - Lock icon overlay if premium (shows credits cost)
  Tap card → preview bottom sheet with "Use This Template" CTA

════════════════════════════════════════════════
SCREEN 5 — MAIN VIDEO EDITOR
════════════════════════════════════════════════
File: features/editor/video_editor_screen.dart

LAYOUT: Full screen, no bottom nav (editing mode).

TOP BAR:
  - Back arrow → confirm discard dialog
  - "New Project" title (editable, tap to rename)
  - "Export" button (gradient pill, blue glow)

VIDEO PREVIEW SECTION (aspect 16:9):
  - VideoPlayer widget (video_player package)
  - Centered play/pause overlay (appears on tap)
  - Bottom mini controls (glassmorphism pill): 
    ⏮ [Rewind 5s] | ▶ [Play/Pause] | ⏭ [Forward 5s] | ⏱ [Timecode]
  - Timecode format: MM:SS / MM:SS

EDITOR TOOLBAR (horizontal ScrollView below preview):
  Icon+Label buttons (48dp height, 50dp min-width each):
  ✂️ Split | ↔ Trim | ⚡ Speed | ↺ Reverse | ✦ Transitions | 
  🎨 Filters | T Text | 😊 Stickers | ✨ AI Tools (teal glow color)
  
  - "AI Tools" button is TEAL (#28DFB5), glowing, always visible
  - Tap "AI Tools" → opens AIToolsPanel as bottom sheet (DraggableScrollableSheet)

TIMELINE SECTION (bottom 35% of screen):
  - CustomScrollView with timeline tracks:
    Track 1: VIDEO track (orange clips)
    Track 2: AUDIO track (blue waveform clips)  
    Track 3: TEXT track (purple clips)
    Track 4: EFFECTS track (teal clips)
  - Horizontal zoom with pinch gesture (InteractiveViewer)
  - Playhead: vertical red line at current position
  - Each clip: RoundedRectangle, drag to reposition, pinch to resize
  - Tap clip → shows clip properties panel (bottom card)

════════════════════════════════════════════════
SCREEN 5B — REFINED VIDEO EDITOR TIMELINE
════════════════════════════════════════════════
File: features/editor/refined_timeline_screen.dart
(Advanced timeline — same as above but with waveform visualization 
and frame thumbnail strip inside video clip tracks)

════════════════════════════════════════════════
SCREEN 6 — AI TOOLS PANEL (Bottom Sheet)
════════════════════════════════════════════════
File: features/ai_tools/ai_tools_panel.dart

DraggableScrollableSheet (minChildSize 0.5, maxChildSize 0.92)
Background: Surface Container, top-center drag handle pill

TITLE: "✨ AI Features" — H2, white, with teal sparkle icon

LIST of AI Tool Cards (ListView, 6 items):
Each card: Container with border (outline-variant), radius 12, 
           padding 12, Row layout:

  1. 🎙️ Audio Denoise
     Subtitle: "Remove background noise instantly"
     "Try" Button → navigates to editor with Audio Denoise tool active

  2. 📝 Auto Captions  
     Subtitle: "Generate subtitles in Telugu, Hindi, English"
     "Try" → AutoCaptionsScreen

  3. 💡 AI Prompts
     Subtitle: "Get content ideas based on trends"
     "Try" → shows PromptSuggestionsBottomSheet

  4. 🔮 Viral Prediction
     Subtitle: "Score your video's viral potential"
     "Try" → ViralPredictionScreen

  5. 🌄 AI Virtual Production
     Subtitle: "Replace backgrounds cinematically"
     "Try" → AIVirtualProductionScreen

  6. ✂️ AI Subject Segmentation
     Subtitle: "Auto-detect & isolate subject"
     "Try" → AISubjectSegmentationScreen

BADGE: "PRO" chip (violet) on items 4, 5, 6 (requires subscription)
FREE label (teal) on items 1, 2, 3

════════════════════════════════════════════════
SCREEN 7 — AI VIRTUAL PRODUCTION
════════════════════════════════════════════════
File: features/ai_tools/virtual_production/ai_virtual_production_screen.dart

TOP BAR: Back | "AI Virtual Production" | "PRO" badge chip

PREVIEW WINDOW (16:9):
  - VideoPlayer showing subject isolated on virtual background
  - Subject has realistic edge feathering (simulated with Stack + 
    gradient overlay at edges)
  - Selected environment shown as background

BACKGROUND CATEGORY TABS (horizontal TabBar below preview):
  [Wedding 💒] [Studio 🎬] [Travel ✈️] [Office 💼] [Nature 🌿] [Custom +]
  TabBarView showing 4-item horizontal scroll of environment thumbnails
  Tap thumbnail → updates preview background

TIME OF DAY SLIDER:
  Label: "🌅 Time of Day"
  Custom Slider with 3 positions: ☀️ Morning | 🌅 Golden Hour | 🌙 Night
  On change → applies color grading filter to preview:
    Morning: cool neutral
    Golden Hour: warm orange (#FFB347 overlay at 20% opacity)
    Night: deep blue (#0A0AFF overlay at 15% opacity)

TOGGLE SWITCHES (SwitchListTile styled):
  ✅ Parallax Motion Effect — "Background moves with phone tilt"
  ✅ Shadow & Ground Grounding — "Subtle foot shadow for realism"  
  ✅ Lighting Match — "Match lighting to background scene"

APPLY BUTTON: Full-width gradient button "Apply to Timeline"
Tap → shows AIProcessingScreen → returns to editor with effect applied

════════════════════════════════════════════════
SCREEN 8 — ENVIRONMENT PICKER
════════════════════════════════════════════════
File: features/ai_tools/virtual_production/environment_picker_screen.dart

TOP: "🌍 Choose Environment" | Credits balance chip "💎 120"
FILTER TABS: [Free] [Premium] [Credits Required]

GridView.builder 2 columns:
Each EnvironmentCard:
  - Full background thumbnail (CachedNetworkImage)
  - Name label at bottom (gradient overlay)
  - If Free: green "FREE" badge
  - If Premium: lock icon + "PRO" badge (tap → pricing screen)
  - If Credits: "💎 50 pts" chip (tap → deduct credits and unlock)

Tap free/unlocked → selects environment, pops back to Virtual Production

════════════════════════════════════════════════
SCREEN 9 — AI SUBJECT SEGMENTATION
════════════════════════════════════════════════
File: features/ai_tools/segmentation/ai_subject_segmentation_screen.dart

HEADER: "✂️ Subject Segmentation" | Quality toggle top-right

SPLIT VIEW DEMO:
  Stack with two halves:
  Left half: Original frame (label "Original" at top)
  Right half: Segmented cutout on new background (label "Segmented")
  Center: vertical divider line with drag handle icon (user can slide 
  to compare — use a custom CompareSlider widget)

QUALITY TOGGLE:
  SegmentedButton: [Standard ⚡] [High Quality ✨ PRO]
  Standard: faster, slightly rough edges
  High Quality: slower, pixel-perfect edges

EDGE REFINEMENT SLIDER:
  "Edge Smoothness" — Rough (0) → Smooth (100)
  Slider updates edge feathering in preview

PROCESSING ANIMATION (when processing):
  Blue scan line sweeping vertically over the image (AnimatedContainer)
  with label "Analyzing subject..."

BOTTOM: "Apply to Timeline" gradient button (full width)

════════════════════════════════════════════════
SCREEN 10 — AUTO CAPTIONS
════════════════════════════════════════════════
File: features/ai_tools/captions/auto_captions_screen.dart

TOP: video preview (upper 40% of screen, VideoPlayer)

CAPTION EDITOR (lower 60%):
  Language Selector Row:
    SegmentedButton: [🇬🇧 English] [తెలుగు] [हिंदी]
  
  Generated Captions List (ListView):
    Each CaptionBlock: 
      - Timestamp: "00:00 – 00:05" (label, teal)
      - Editable TextField with caption text
      - Row: edit icon + delete icon (right side)
    Show 4-5 sample blocks with realistic caption text

  STYLE ROW (horizontal scroll):
    Caption style presets as chips:
    [Default] [Bold] [Cinematic] [Neon Glow] [Word-by-Word]

  FONT SELECTOR:
    DropdownButton showing font previews in selected script

  COLOR PICKER:
    Row of 8 color circles (tap to select caption background color)

BOTTOM: "Export with Captions" gradient button

════════════════════════════════════════════════
SCREEN 11 — INBUILT FONT KEYBOARD
════════════════════════════════════════════════
File: features/ai_tools/fonts/inbuilt_font_keyboard_screen.dart

MINI PREVIEW: Small video frame at top showing live text preview

TEXT INPUT: TextField "Type here..." with custom cursor (blue)

SCRIPT TABS (TabBar):
  [Latin] [తె Telugu] [हि Hindi] [ع Arabic] [த Tamil]

FONT GRID (GridView 4 columns):
  Each FontCell: font name rendered in that font/script, 
  selected state: blue border + background tint

STYLE ROW:
  ToggleButtons: [B Bold] [I Italic] [S Shadow] [O Outline] [G Gradient]

SIZE SLIDER: "Text Size" — Small → Large (12dp to 72dp)

COLOR SECTION:
  "Text Color" label + HorizontalColorPicker (custom wheel or strip)

ANIMATION DROPDOWN:
  DropdownButton: [None] [Typewriter] [Fade In] [Bounce] [Slide Up]

BOTTOM: "Add to Video" gradient button

════════════════════════════════════════════════
SCREEN 12 — VIRAL PREDICTION
════════════════════════════════════════════════
File: features/ai_tools/viral/viral_prediction_screen.dart

HEADER: "🔮 Viral Score Analyzer"

SCORE METER (center of screen):
  Use fl_chart RadarChart or custom CustomPainter arc:
  - Large arc (270° sweep), colored:
    Red 0-40% | Yellow 40-70% | Green 70-100%
  - Center text: "78" (large, bold, gradient) + "/100" (small, grey)
  - "Good Potential 🔥" label below center value
  Animate score from 0→78 on screen open (1.5s curve animation)

SCORE BREAKDOWN CARDS (4 cards, 2×2 grid):
  Each card: icon | label | percentage bar + value
  1. 📌 Trending Topics Match — 82%
  2. ⏱ Watch Time Potential — 74%
  3. 🎵 Audio Trend Score — 80%
  4. # Hashtag Relevance — 71%
  Each percentage bar: LinearProgressIndicator with gradient

SUGGESTIONS SECTION:
  "💡 Improve Your Score" — H2
  List of suggestion chips (OutlinedButton style, orange accent):
  "Add trending hashtags" | "Trim intro < 3 sec" | "Add captions"

BOTTOM: "Optimize Now" gradient button → opens relevant editor tool

════════════════════════════════════════════════
SCREEN 13 — PODCAST STUDIO
════════════════════════════════════════════════
File: features/podcast/podcast_studio_screen.dart

HEADER: "🎙️ Podcast Studio"

PROFILE TYPE SELECTOR:
  Horizontal single-select chips: [Teacher] [Creator] [Student] [Business]
  Selected: filled gradient background, unselected: outlined

RECORD PANEL (center):
  Large circular record button (80dp radius):
    - Red fill when recording, dark surface when stopped
    - Pulsing animation (scale 1.0→1.1→1.0 loop) when recording
  Waveform visualizer (AudioWaveforms package):
    - Shows live waveform animation when recording
    - Shows playback waveform when playing saved recording
  Timer: "00:00 / 60:00" — monospace font, white
  Transport controls row:
    [⏮ -5s] [⏸ Pause/Resume] [⏭ +5s] [🔴 Stop]

EDITING TOOLS (Row of action buttons):
  [🔇 Noise Remove] [📊 Normalize] [🎵 Add Intro Music] [📤 Export as Video]
  Each as an outlined card button

SAVED EPISODES (ListView):
  Episode card: thumbnail/icon + title + duration + date + play button
  Show 3 sample episodes

════════════════════════════════════════════════
SCREEN 14 — TRENDING TOPICS & HASHTAGS
════════════════════════════════════════════════
File: features/trending/trending_screen.dart

TOP BAR: "📈 What's Trending Today" | date badge (e.g., "May 2025")
Refresh icon top-right (calls refresh API/mock data)

SECTION 1 — Trending Topics:
  ListView of TopicCards:
    Each: topic icon (emoji) + title + category badge + "Use in Video" button
    Examples:
      "🤖 AI Tools 2025" — Technology — "Use in Video"
      "💒 Wedding Season Reels" — Wedding — "Use in Video"  
      "📱 Telugu Creator Tips" — Regional — "Use in Video"
      "💼 Business Tips 60sec" — Business — "Use in Video"

SECTION 2 — Trending Hashtags:
  Wrap widget with colored chips (hashtag style):
    #ViralReels | #TeluguCreator | #AIVideo | #Trending | 
    #SmallBusiness | #Wedding2025 | #ContentCreator | #Reels
  Each chip: outlined blue border, copy icon (tap copies to clipboard),
    "+" icon (tap adds to active project's caption)

SECTION 3 — AI Prompt Suggestions:
  Title: "💡 Content Ideas For You"
  ListView of PromptCards:
    Each: prompt text in quotes + "Copy Prompt" button (outlined)
    Examples:
      "Create a 30-second reel about AI tools for small businesses"
      "Top 5 wedding trends in 2025 — quick cuts with trending audio"

════════════════════════════════════════════════
SCREEN 15 — MONETIZATION / PRICING
════════════════════════════════════════════════
File: features/monetization/pricing_screen.dart

HEADER: "💎 Upgrade V-GEN AI"
Subtitle: "Unlock all AI features. Made for Indian creators."

PLAN CARDS (vertical ListView):

  CARD 1 — Free Plan:
    Border: outline-variant (grey)
    "Current Plan" badge (grey chip)
    Features list: Basic backgrounds | Limited export | Watermark on videos
    Button: "Current Plan" (disabled, grey)

  CARD 2 — Daily Plans:
    Border: Primary Blue
    Title: "Daily Access ⚡"
    3 sub-options as RadioListTile: ₹29 | ₹49 | ₹99
    Features: No watermark | HD export | Basic AI tools
    Button: "Buy Daily Pass" (filled blue)
    Tap → Razorpay payment sheet

  CARD 3 — Monthly Pro: ⭐ RECOMMENDED BADGE ⭐
    Border: AI Pulse gradient border (2px)
    Title: "Pro Creator 🚀"
    3 sub-options: ₹199 | ₹299 | ₹399/month
    Features: All AI tools | Virtual Production | Viral Predictor | 
               No watermark | HD export | Priority support
    Button: "Go Pro" (full gradient)
    Glow shadow on this card

  CARD 4 — 6-Month Plan:
    Border: gold (#FFD700)
    "Best Value — Save 40%" badge (gold)
    Price: ₹1599 (strike-through ₹2394)
    All Pro features + team collaboration
    Button: "Subscribe 6 Months" (gold gradient)

TEMPLATE MARKETPLACE SECTION:
  Divider with "OR EARN MONEY" label
  Card: "🛒 Sell Your Templates"
    "Earn from your creations. 5–10% platform fee only."
    "Start Selling" outlined button → TemplateMarketplaceScreen

════════════════════════════════════════════════
SCREEN 16 — TEMPLATE MARKETPLACE
════════════════════════════════════════════════
File: features/templates/template_marketplace_screen.dart

TOP TABS: TabBar ["My Templates" | "Browse"]

MY TEMPLATES TAB:
  EARNINGS DASHBOARD CARD (surface container, gradient left border):
    💰 Total Earned: ₹2,340
    📦 Templates Sold: 47
    ⭐ Rating: 4.8/5.0
    "Withdraw Earnings" outlined button

  UPLOAD CARD:
    DottedBorder (radius 12, blue dashed), upload icon, 
    "Upload New Template" text
    Tap → ImagePicker/FilePicker, then metadata form sheet

  LISTED TEMPLATES (ListView):
    Each card: thumbnail | template name | price (set by creator) | 
    downloads count | edit price button | unpublish toggle

BROWSE TAB:
  SearchBar + filter chips
  GridView of marketplace templates (same as TemplateLibrary but 
  shows creator name + price + purchase button)

════════════════════════════════════════════════
SCREEN 17 — SOCIAL MEDIA DIRECT POST
════════════════════════════════════════════════
File: features/social/social_post_screen.dart

HEADER: "📤 Post to Social Media"

VIDEO THUMBNAIL PREVIEW (large, 16:9, with play overlay)

PLATFORM SELECTOR (grid 3×2):
  Each PlatformButton: platform icon + name, selected state = gradient border
  [📸 Instagram] [▶️ YouTube] [👍 Facebook]
  [📱 WhatsApp] [🐦 Twitter/X] [✈️ Telegram]
  (Multi-select allowed — share to multiple platforms)

CAPTION TEXT AREA:
  TextField multiline, hint "Write your caption..."
  Character counter (right bottom of field)
  Emoji picker button (left of field)

HASHTAG CHIPS BELOW CAPTION:
  Auto-populated from TrendingScreen hashtags
  Tappable chips to remove, "Add hashtags" chip to add more

SCHEDULE SECTION:
  Row: "Post Now" | "Schedule" toggle
  If "Schedule" selected: DateTimePicker appears below

BOTTOM: 
  "Post Now" gradient button (full width) OR "Schedule Post" button
  Tap → shows upload progress dialog → SubmissionSuccessScreen

════════════════════════════════════════════════
SCREEN 18 — PROFILE & CREDITS
════════════════════════════════════════════════
File: features/profile/profile_screen.dart

PROFILE HEADER:
  CircleAvatar (80dp radius) with camera icon overlay (edit photo)
  Username "@creator_name" — H1, white
  "Edit Profile" outlined button (small)

STATS ROW (3 equal cards):
  [📹 12 Videos] [📋 5 Templates] [👥 1.2K Followers]

CREDITS SECTION (gradient border card):
  "💎 Credits Balance" — H2
  Balance: "120 pts" — large number, gradient text
  LinearProgressIndicator: progress to next reward tier
  "Next reward at 200 pts — 80 pts to go"
  "Earn More Credits" button (outlined blue)
  
  Credits Activity List:
    "✅ Uploaded template → +30 pts"
    "🌄 Used Palace Background → -50 pts"
    "📤 Shared to Instagram → +10 pts"

SETTINGS SECTION (ListTile style):
  [👤 Account Settings]
  [🔔 Notifications]  
  [🌐 Language (English / తెలుగు / हिंदी)]
  [💎 Subscription Status]
  [🎨 Brand Kit]
  [❓ Help & Support]
  [📝 Send Feedback]
  [🚪 Logout]

════════════════════════════════════════════════
SCREEN 19 — BRAND KIT
════════════════════════════════════════════════
File: features/profile/brand_kit_screen.dart

HEADER: "🎨 Brand Kit" | "Business/Agency" chip

LOGO SECTION:
  DottedBorder circle: tap to upload logo (ImagePicker)
  Shows logo preview once uploaded

BRAND COLORS:
  Row of 3 ColorSwatch circles + "+" add button
  Tap swatch → shows color picker dialog (flutter_colorpicker)
  Colors auto-applied to new project templates

BRAND FONTS:
  "Primary Font" — DropdownButton (shows font preview)
  "Secondary Font" — DropdownButton
  (uses same font list as InbuiltFontKeyboard)

AUTO-APPLY TOGGLE:
  SwitchListTile: "Apply brand kit to all new projects"
  Subtitle: "Logo, colors and fonts applied automatically"

TEAM COLLABORATION:
  Section title: "👥 Team Members"
  Member list (ListView):
    Each member: CircleAvatar + name + role badge (Owner/Editor/Viewer)
    Role badge colors: Owner=gold, Editor=blue, Viewer=grey
  "Invite Team Member" outlined button with email TextField

════════════════════════════════════════════════
SCREEN 20 — EXPORT & SHARE
════════════════════════════════════════════════
File: features/export/export_screen.dart

HEADER: "🎬 Export Your Video"

VIDEO THUMBNAIL PREVIEW (16:9, shows final video thumbnail)

RESOLUTION SELECTOR:
  SegmentedButton: [720p] [1080p HD] [4K ✨ Pro]
  Non-pro users: 4K shows lock icon + "Upgrade" tooltip

FORMAT SELECTOR:
  SegmentedButton: [MP4] [MOV] [GIF]

FRAME RATE:
  SegmentedButton: [24fps] [30fps] [60fps Pro]

QUALITY SLIDER:
  "Compression Quality" — Low → High
  Shows estimated file size below: "~45 MB"

WATERMARK TOGGLE:
  SwitchListTile: "Remove Watermark" 
  Free users: switch is locked with lock icon overlay
  Shows watermark preview on thumbnail if ON

AUTO-SAVE TOGGLE:
  SwitchListTile: "Auto-save to Gallery"

ESTIMATED TIME: "⏱ Estimated export time: ~2 minutes"

EXPORT BUTTON: Full-width gradient "Export Now"
Tap → shows linear progress dialog:
  LinearProgressIndicator (gradient fill), "Exporting... 67%"
  Cancel button
  On complete → ExportSuccessDialog with share options

════════════════════════════════════════════════
SCREEN 21 — HELP & SUPPORT
════════════════════════════════════════════════
File: features/support/help_support_screen.dart

SEARCH BAR: "Search help articles..."

POPULAR TOPICS (GridView 2 cols):
  [🎬 Getting Started] [💎 Subscription]
  [✨ AI Features] [📤 Export Issues]
  [🎙 Podcast] [💰 Earnings]

FAQ SECTION (ExpansionTile list):
  Q: "How do I remove the watermark?"
  Q: "How does Viral Score work?"
  Q: "Can I post directly to Instagram?"
  Q: "What is AI Virtual Production?"
  Q: "How do I earn credits?"
  (5-7 FAQ items with realistic answers)

CONTACT SECTION:
  "Still need help?"
  [📧 Email Support] [💬 Live Chat] [📝 Send Feedback]

════════════════════════════════════════════════
SCREEN 22 — SEND FEEDBACK
════════════════════════════════════════════════
File: features/support/send_feedback_screen.dart

HEADER: "📝 Send Feedback"
Subtitle: "Help us improve V-GEN AI for you"

FEEDBACK TYPE (single select chips):
  [🐛 Bug Report] [💡 Feature Request] [👍 General Feedback]

RATING SECTION:
  "Overall Experience"
  Row of 5 star icons (tap to rate) — filled = gold, empty = outline

FEEDBACK TEXT AREA:
  TextField multiline, hint "Describe your feedback in detail..."
  Min 3 lines visible, expands to 8

ATTACHMENT (optional):
  "Attach Screenshot (optional)"
  DottedBorder row with image icon + "Tap to attach" text
  Shows thumbnail preview once image attached

SUBMIT BUTTON: "Submit Feedback" (gradient, full width)
Tap → AIProcessingScreen (brief loading) → SubmissionSuccessScreen

════════════════════════════════════════════════
SCREEN 23 — SUBMISSION SUCCESS
════════════════════════════════════════════════
File: features/support/submission_success_screen.dart

Full-screen centered content:
  Lottie animation: success checkmark (green circle, checkmark appears)
  Title: "Feedback Submitted! 🎉" — H1, white
  Subtitle: "Thank you! We'll review your feedback within 24 hours."
  "+10 Credits Earned!" chip (teal, with sparkle icon)
  
  Buttons:
    "Back to Home" → gradient button → HomeScreen
    "Submit More Feedback" → outlined button → SendFeedbackScreen

════════════════════════════════════════════════
SCREEN 24 — AI PROCESSING LOADING STATE
════════════════════════════════════════════════
File: features/ai_tools/ai_processing_screen.dart

Full-screen overlay (used as route or dialog):
  Background: #131318 at 95% opacity with blur
  
  Center content:
    Animated logo: "V-GEN AI" with pulsing glow ring
    Lottie animation: AI brain/neural network (blue/violet)
    
    Loading message (changes every 2 seconds, AnimatedSwitcher):
      "Analyzing your subject..."
      "Applying AI magic..."
      "Matching lighting conditions..."
      "Almost ready..."
    
    LinearProgressIndicator (gradient, width 200dp)
    
    "Cancel" TextButton (appears after 5 seconds)
  
  Used by: VirtualProduction, SubjectSegmentation, AutoCaptions, 
           AudioDenoise, ViralPrediction

════════════════════════════════════════════════
GLOBAL COMPONENTS
════════════════════════════════════════════════

1. BOTTOM NAVIGATION BAR (VgenBottomNav widget):
   Tabs: Home | Templates | Create | Podcast | Profile
   - Home → HomeScreen
   - Templates → TemplateLibraryScreen  
   - Create (FAB, gradient pill) → opens CreateOptionsBottomSheet:
       [🎬 New Video Project] [📱 Use Template] [🎙 New Podcast]
   - Podcast → PodcastStudioScreen
   - Profile → ProfileScreen
   
   Glassmorphism background: BackdropFilter + #1B1B20 at 80% opacity
   Active indicator: Blue dot below icon + blue icon color

2. VGEN_APP_THEME (ThemeData):
   colorScheme: ColorScheme.dark() with all tokens from DESIGN.md
   useMaterial3: true
   fontFamily: 'Inter'
   All button themes preset with radius 12, gradient decoration via 
   ButtonStyle with Material3 shape

3. ROUTING (GoRouter):
   '/' → SplashScreen
   '/onboarding' → OnboardingScreen
   '/home' → HomeScreen (ShellRoute with BottomNav)
   '/home/templates' → TemplateLibraryScreen
   '/home/podcast' → PodcastStudioScreen
   '/home/profile' → ProfileScreen
   '/editor' → VideoEditorScreen
   '/editor/ai-tools' → AIToolsPanel (bottom sheet)
   '/editor/virtual-production' → AIVirtualProductionScreen
   '/editor/virtual-production/environments' → EnvironmentPickerScreen
   '/editor/segmentation' → AISubjectSegmentationScreen
   '/editor/captions' → AutoCaptionsScreen
   '/editor/viral' → ViralPredictionScreen
   '/editor/fonts' → InbuiltFontKeyboardScreen
   '/editor/export' → ExportScreen
   '/trending' → TrendingScreen
   '/pricing' → PricingScreen
   '/marketplace' → TemplateMarketplaceScreen
   '/social-post' → SocialPostScreen
   '/profile/brand-kit' → BrandKitScreen
   '/help' → HelpSupportScreen
   '/feedback' → SendFeedbackScreen
   '/feedback/success' → SubmissionSuccessScreen
   '/ai-processing' → AIProcessingScreen

4. GRADIENT BUTTON WIDGET (GradientButton):
   Container with BoxDecoration gradient (#2792FF→#6800EC, 135°),
   radius 12, glow shadow (BoxShadow blue at 30%, blur 12)
   Child: TextButton with white text, Inter Bold 14px

5. GLASS CARD WIDGET (GlassCard):
   Container with:
     decoration: BoxDecoration(
       color: Color(0xFF1A1A2E).withOpacity(0.8),
       border: Border.all(color: Colors.white.withOpacity(0.08)),
       borderRadius: BorderRadius.circular(12),
     )
   ClipRRect + BackdropFilter(filter: ImageFilter.blur(sigmaX:20, sigmaY:20))

════════════════════════════════════════════════
STATE MANAGEMENT PLAN
════════════════════════════════════════════════

Use Riverpod (flutter_riverpod) for all state:

Providers to create:

  // User & Auth
  userProvider → StateNotifierProvider<UserNotifier, UserModel?>
  
  // Editor
  activeProjectProvider → StateNotifierProvider<ProjectNotifier, VideoProject>
  playbackProvider → StateProvider<PlaybackState>
  timelineProvider → StateNotifierProvider<TimelineNotifier, TimelineState>
  
  // AI Tools  
  viralScoreProvider → FutureProvider<ViralScore>
  captionsProvider → StateNotifierProvider<CaptionsNotifier, List<Caption>>
  virtualBgProvider → StateProvider<EnvironmentModel?>
  
  // Trending
  trendingTopicsProvider → FutureProvider<List<TrendingTopic>>
  trendingHashtagsProvider → FutureProvider<List<String>>
  
  // Monetization
  subscriptionProvider → StateProvider<PlanType>
  creditsProvider → StateNotifierProvider<CreditsNotifier, int>

════════════════════════════════════════════════
MOCK DATA (use until backend ready)
════════════════════════════════════════════════

Templates:
  List of 12 TemplateModel with: id, name, thumbnailUrl, viralScore, 
  category, isTrending, isPremium, creditCost, useCount

Trending Topics:
  ["AI Tools 2025", "Wedding Season Reels", "Telugu Creator Tips",
   "Small Business Shorts", "Bollywood Dance Trends", "Tech Unboxing"]

Trending Hashtags:
  ["#ViralReels", "#TeluguCreator", "#AIVideo", "#Trending",
   "#SmallBusiness", "#Wedding2025", "#ContentCreator", "#Reels",
   "#IndianCreator", "#YouTubeShorts"]

Plans:
  Free: 0₹ | Daily: [29, 49, 99] | Monthly: [199, 299, 399] | 
  SixMonth: 1599

════════════════════════════════════════════════
ANDROID-SPECIFIC REQUIREMENTS
════════════════════════════════════════════════

AndroidManifest.xml permissions:
  INTERNET, CAMERA, RECORD_AUDIO, READ_EXTERNAL_STORAGE,
  WRITE_EXTERNAL_STORAGE, READ_MEDIA_VIDEO, READ_MEDIA_IMAGES,
  FOREGROUND_SERVICE, VIBRATE

minSdkVersion: 21 (Android 5.0)
targetSdkVersion: 34
compileSdkVersion: 34

build.gradle: multidex enabled, kapt for annotation processing

pubspec.yaml assets:
  - assets/fonts/Inter/ (all weights)
  - assets/animations/ (Lottie JSON files)
  - assets/images/onboarding/
  - assets/images/environments/ (placeholder backgrounds)

════════════════════════════════════════════════
IMPLEMENTATION PRIORITY ORDER
════════════════════════════════════════════════

Phase 1 (Core Shell):
  1. app_colors.dart + app_theme.dart
  2. main.dart + app.dart + GoRouter setup
  3. VgenBottomNav widget
  4. GradientButton + GlassCard widgets
  5. SplashScreen → OnboardingScreen → HomeScreen (navigation working)

Phase 2 (Main Screens):
  6. HomeScreen (all 5 sections with mock data)
  7. TemplateLibraryScreen
  8. VideoEditorScreen (UI only, mock playback)
  9. AIToolsPanel (bottom sheet)
  10. ProfileScreen + CreditsSection

Phase 3 (AI Features):
  11. ViralPredictionScreen (animated score meter)
  12. AutoCaptionsScreen
  13. AIVirtualProductionScreen + EnvironmentPicker
  14. AISubjectSegmentationScreen (compare slider)
  15. InbuiltFontKeyboardScreen

Phase 4 (Content & Business):
  16. PodcastStudioScreen (with audio_waveforms)
  17. TrendingScreen
  18. PricingScreen (all plan cards)
  19. TemplateMarketplaceScreen
  20. SocialPostScreen

Phase 5 (Support & Polish):
  21. ExportScreen
  22. BrandKitScreen
  23. HelpSupportScreen
  24. SendFeedbackScreen + SubmissionSuccessScreen
  25. AIProcessingScreen
  26. Animations polish (flutter_animate)
  27. Lottie integration

════════════════════════════════════════════════
QUALITY CHECKLIST
════════════════════════════════════════════════

✅ Every screen from the zip is implemented (all 25)
✅ All buttons have onTap handlers (navigate or show snackbar if WIP)
✅ Design tokens match DESIGN.md exactly
✅ Bottom navigation works on all main screens
✅ GoRouter handles all routes with proper back navigation
✅ No hardcoded colors (use AppColors class)
✅ No hardcoded strings (use AppStrings class)
✅ All shimmer/loading states implemented
✅ AI Processing screen used for all async AI operations
✅ Glassmorphism on: BottomNav, AppBar, modal sheets
✅ Gradient AI Pulse used on: FAB, primary buttons, active borders
✅ Inter font loaded for all text
✅ Telugu/Hindi script displayed correctly in fonts screen
✅ Viral score meter animates on load
✅ Credits balance shown in relevant screens
✅ Razorpay integrated on pricing screen
✅ Permission handler called before camera/mic access
✅ CachedNetworkImage with shimmer on all network images
✅ Safe area respected on all screens (SafeArea widget)
✅ Dark theme only (no light theme toggle needed)
```

---

# ═══════════════════════════════════════════════
# SECTION 5 — HOW TO USE IN ANTIGRAVITY
# ═══════════════════════════════════════════════

## Step-by-Step Antigravity Workflow:

### Step 1 — Project Setup
```
In Antigravity:
1. Click "New Project"
2. Select: Flutter | Android | Dark Theme
3. Project name: vgen_ai
4. Upload zip: stitch_v_gen_ai_creator_suite.zip
   (Antigravity will auto-read all screen.png and code.html files)
```

### Step 2 — Paste Master Prompt
```
Go to: Prompt / Instructions field
Paste the ENTIRE ANTIGRAVITY PROMPT from Section 4 above
(from "BUILD a complete production-ready..." to the end of quality checklist)
```

### Step 3 — Upload References
```
In the "Reference Files" section, upload:
- stitch_v_gen_ai_creator_suite.zip (the zip you already have)
Tell Antigravity: "Use all screen.png files as pixel-perfect UI references 
and all code.html files as component structure references"
```

### Step 4 — Generate in Phases
```
Phase 1 prompt add-on:
"Generate Phase 1 first: app_colors.dart, app_theme.dart, main.dart, 
app.dart, VgenBottomNav, GradientButton, GlassCard, SplashScreen, 
OnboardingScreen, and HomeScreen with working navigation."

Phase 2 prompt add-on:
"Now generate Phase 2: TemplateLibraryScreen, VideoEditorScreen, 
AIToolsPanel, and ProfileScreen."

(Continue phase by phase for best results)
```

### Step 5 — Key Reminders for Antigravity
```
If it skips any screen, say:
"You missed [screen name]. Generate it now following the exact 
design spec in the prompt."

If colors are wrong, say:
"Use ONLY colors from AppColors class. Background must be #131318, 
primary buttons must use gradient #2792FF → #6800EC."

If navigation is broken, say:
"Fix GoRouter — all routes listed in the prompt must work. 
Test that back navigation pops correctly from all editor sub-screens."
```

---

# ═══════════════════════════════════════════════
# SECTION 6 — PUBSPEC.YAML (READY TO USE)
# ═══════════════════════════════════════════════

```yaml
name: vgen_ai
description: V-GEN AI — AI-powered video editing & content creation for Indian creators
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  go_router: ^13.0.0
  flutter_riverpod: ^2.5.0
  riverpod_annotation: ^2.3.0
  video_player: ^2.8.0
  chewie: ^1.7.0
  google_fonts: ^6.2.0
  lottie: ^3.1.0
  shimmer: ^3.0.0
  flutter_animate: ^4.5.0
  cached_network_image: ^3.3.0
  fl_chart: ^0.67.0
  record: ^5.1.0
  just_audio: ^0.9.36
  audio_waveforms: ^1.0.5
  camera: ^0.10.5
  firebase_core: ^2.27.0
  firebase_auth: ^4.18.0
  cloud_firestore: ^4.15.0
  firebase_storage: ^11.7.0
  razorpay_flutter: ^1.3.6
  share_plus: ^7.2.1
  google_mobile_ads: ^4.0.0
  image_picker: ^1.0.7
  permission_handler: ^11.3.0
  path_provider: ^2.1.2
  intl: ^0.19.0
  url_launcher: ^6.2.5
  flutter_svg: ^2.0.10+1
  dotted_border: ^2.1.0
  smooth_page_indicator: ^1.1.0
  shared_preferences: ^2.2.2
  flutter_colorpicker: ^1.0.3
  file_picker: ^6.1.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.8
  riverpod_generator: ^2.3.9
  riverpod_lint: ^2.3.7
  flutter_lints: ^3.0.0

flutter:
  uses-material-design: true
  assets:
    - assets/fonts/Inter/
    - assets/animations/
    - assets/images/onboarding/
    - assets/images/environments/
  fonts:
    - family: Inter
      fonts:
        - asset: assets/fonts/Inter/Inter-Regular.ttf
          weight: 400
        - asset: assets/fonts/Inter/Inter-Medium.ttf
          weight: 500
        - asset: assets/fonts/Inter/Inter-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/Inter/Inter-Bold.ttf
          weight: 700
        - asset: assets/fonts/Inter/Inter-Black.ttf
          weight: 900
```

---

*Document generated from: stitch_v_gen_ai_creator_suite.zip*
*Screens analyzed: 25 | Design tokens: from DESIGN.md | Platform: Android Flutter/Dart*
*Target: Antigravity AI App Builder | Project: V-GEN AI*
