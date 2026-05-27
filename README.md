# ⚡ V-GEN AI — Next-Gen AI Content Creation Suite

V-GEN AI is a premium, state-of-the-art AI-powered video editing, content creation, and analytics suite designed specifically for modern digital creators. The application is built using a futuristic **deep dark theme with glassmorphism aesthetics** and features native support for regional languages (Telugu, Hindi) alongside English to cater to Indian creators.

This repository hosts a hybrid ecosystem containing:
1. **`vgen_ai`**: A full-scale, modular **Flutter application** utilizing Riverpod state management and Go_Router.
2. **`stitch_v_gen_ai_creator_suite`**: An interactive web preview catalog consisting of **26 distinct UI/UX screen specifications** written in pixel-perfect Tailwind CSS.

---

## 🎨 Premium Design System

V-GEN AI implements a strict, cohesive design system across both the Flutter codebase and the web previews:

- **Theme**: Deep Futuristic Dark + Neon Glassmorphism
- **Color Palette**:
  - **Background**: `#131318` (Deep Space Dark)
  - **Surface**: `#1F1F25` (Elevated Charcoal)
  - **Primary**: `#A5C8FF` (Electric Light Blue)
  - **Primary Container**: `#2792FF` (Glow Blue)
  - **Secondary**: `#D1BCFF` (Neon Violet)
  - **Secondary Container**: `#6800EC` (Deep Violet)
  - **Tertiary**: `#28DFB5` (Teal AI glow)
- **Typography**: `Inter` Font exclusively, engineered for clear legibility and sleek digital appearance.
- **Glassmorphism**: Backdrop blur (20px), low-opacity surface tints, and thin luminous borders (`rgba(255,255,255,0.08)`).
- **Glow Effects**: Box shadow glows around active AI items (`#2792FF` at 30% opacity).

---

## 🚀 Key Features

*   **🎬 Pro Timeline Editor**: Standard and refined video editing tracks featuring frame-split thumbnails, zoom capabilities, and layered audio/text/effects.
*   **🔮 Viral Prediction Engine**: Instantly score your video's virality out of 100 based on trending topic matches, watch time potential, hashtag relevance, and audio popularity.
*   **🌄 AI Virtual Production**: Replace backgrounds in real-time with automatic edge-feathering, ground grounding shadow layers, parallax motion effects, and time-of-day color grading.
*   **🎙️ Podcast Studio**: High-fidelity audio recorder with real-time waveform visualization, automatic background noise removal (denoising), and audio normalization.
*   **✂️ AI Subject Segmentation**: Compare original vs. segmented cutouts with a dynamic compare slider, variable edge-smoothness, and standard vs. high-quality presets.
*   **📝 Auto Captions**: Auto-generate highly animated, styled subtitles in Telugu, Hindi, and English with customizable color themes, layouts, and styles.
*   **🔡 Inbuilt Script Keyboard**: Native support for Latin, Telugu, Hindi, Tamil, and Arabic typography directly within the video editor text layer.
*   **📈 Trends & Discovery Hub**: Dynamic tracking of weekly trending topics and hashtags with easy copy and project injection capabilities.
*   **🛒 Creator Marketplace**: Seamless templates library, pricing plans (Daily/Monthly Pro/Best Value integration), and template seller marketplace.

---

## 📂 Project Architecture

The codebase follows **Clean Architecture & Feature-First Directory Structure** principles:

```
V-Gen Ai/
├── vgen_ai/                       # 📱 Main Flutter Application
│   ├── lib/
│   │   ├── main.dart              # App bootstrap
│   │   ├── app.dart               # Theme and Router config
│   │   ├── core/                  # Shared system
│   │   │   ├── theme/             # Colors, typography, gradients
│   │   │   ├── constants/         # Sizes, strings, routes
│   │   │   └── widgets/           # Glassmorphism cards, buttons, nav
│   │   └── features/              # Feature modules
│   │       ├── splash/            # Luminous launch screen
│   │       ├── onboarding/        # Slide-based first-run guides
│   │       ├── home/              # Dashboard, quick actions, trends
│   │       ├── editor/            # Advanced timeline editor
│   │       ├── ai_tools/          # Virtual background, segmentation, captions
│   │       ├── templates/         # Template library & marketplace
│   │       ├── podcast/           # Recording and wave editing
│   │       ├── monetization/      # Subscriptions and pass plans
│   │       └── profile/           # User details, brand kit, credits
│   └── pubspec.yaml               # Flutter package definitions
│
├── stitch_v_gen_ai_creator_suite/ # 💻 Interactive Tailwind Web Previews
│   └── [26 screen folders]/       # Screen specific source codes and screenshots
│
└── README.md                      # Project overview & documentation
```

---

## 📺 Video Demonstration

Experience a full walkthrough of V-GEN AI's creation capabilities:

🎬 **[Watch the Demonstration Video](WhatsApp%20Video%202026-05-02%20at%204.39.27%20PM.mp4)** *(or open the file locally in the repository)*

---

## 📸 Interactive Screen Catalog

Below is a complete visual catalog of the **26 screens** designed and implemented inside V-GEN AI. Each screenshot is linked directly to its interactive HTML code.

### 🌟 1. Core Onboarding & Navigation
| Splash Screen | Onboarding Slide | Home Dashboard |
| :---: | :---: | :---: |
| ![Splash Screen](stitch_v_gen_ai_creator_suite/splash_screen/screen.png) | ![Onboarding](stitch_v_gen_ai_creator_suite/onboarding_slide_1/screen.png) | ![Home Dashboard](stitch_v_gen_ai_creator_suite/home_dashboard/screen.png) |
| [Interactive Code](stitch_v_gen_ai_creator_suite/splash_screen/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/onboarding_slide_1/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/home_dashboard/code.html) |

### 🛠️ 2. Professional Editing Suite
| Main Video Editor | Refined Timeline | AI Processing State |
| :---: | :---: | :---: |
| ![Video Editor](stitch_v_gen_ai_creator_suite/main_video_editor/screen.png) | ![Refined Timeline](stitch_v_gen_ai_creator_suite/refined_video_editor_timeline/screen.png) | ![AI Loader](stitch_v_gen_ai_creator_suite/ai_processing_loading_state/screen.png) |
| [Interactive Code](stitch_v_gen_ai_creator_suite/main_video_editor/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/refined_video_editor_timeline/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/ai_processing_loading_state/code.html) |

### 🧠 3. Advanced AI Tools Panel
| AI Tools Panel | AI Virtual Production | Environment Picker |
| :---: | :---: | :---: |
| ![AI Tools](stitch_v_gen_ai_creator_suite/ai_tools_panel/screen.png) | ![Virtual Production](stitch_v_gen_ai_creator_suite/ai_virtual_production/screen.png) | ![Environment Picker](stitch_v_gen_ai_creator_suite/environment_picker/screen.png) |
| [Interactive Code](stitch_v_gen_ai_creator_suite/ai_tools_panel/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/ai_virtual_production/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/environment_picker/code.html) |

### 🔍 4. Precision Segmentation & Captions
| AI Subject Segmentation | Auto Captions | Inbuilt Font Keyboard |
| :---: | :---: | :---: |
| ![Segmentation](stitch_v_gen_ai_creator_suite/ai_subject_segmentation/screen.png) | ![Captions](stitch_v_gen_ai_creator_suite/auto_captions_screen/screen.png) | ![Font Keyboard](stitch_v_gen_ai_creator_suite/inbuilt_font_keyboard/screen.png) |
| [Interactive Code](stitch_v_gen_ai_creator_suite/ai_subject_segmentation/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/auto_captions_screen/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/inbuilt_font_keyboard/code.html) |

### 📈 5. Creators Growth & Viral Analytics
| Viral Score Predictor | Trending Topics Hub | Futuristic Creator View |
| :---: | :---: | :---: |
| ![Viral Predictor](stitch_v_gen_ai_creator_suite/viral_prediction_screen/screen.png) | ![Trending](stitch_v_gen_ai_creator_suite/trending_topics_hashtags/screen.png) | ![Futuristic Creator](stitch_v_gen_ai_creator_suite/futuristic_ai_creator/screen.png) |
| [Interactive Code](stitch_v_gen_ai_creator_suite/viral_prediction_screen/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/trending_topics_hashtags/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/futuristic_ai_creator/code.html) |

### 🎙️ 6. Audio & Streaming
| Podcast Studio | Social Direct Post | Export & Share |
| :---: | :---: | :---: |
| ![Podcast Studio](stitch_v_gen_ai_creator_suite/podcast_studio/screen.png) | ![Social Share](stitch_v_gen_ai_creator_suite/social_media_direct_post/screen.png) | ![Export](stitch_v_gen_ai_creator_suite/export_share/screen.png) |
| [Interactive Code](stitch_v_gen_ai_creator_suite/podcast_studio/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/social_media_direct_post/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/export_share/code.html) |

### 💰 7. Marketplace & Subscriptions
| Monetization Pricing | Template Library | Template Marketplace |
| :---: | :---: | :---: |
| ![Pricing](stitch_v_gen_ai_creator_suite/monetization_pricing/screen.png) | ![Template Library](stitch_v_gen_ai_creator_suite/template_library/screen.png) | ![Template Marketplace](stitch_v_gen_ai_creator_suite/template_marketplace/screen.png) |
| [Interactive Code](stitch_v_gen_ai_creator_suite/monetization_pricing/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/template_library/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/template_marketplace/code.html) |

### 🛠️ 8. User Operations & Profile
| Profile & Credits | Brand Kit Settings | Help Center |
| :---: | :---: | :---: |
| ![Profile](stitch_v_gen_ai_creator_suite/profile_credits/screen.png) | ![Brand Kit](stitch_v_gen_ai_creator_suite/brand_kit/screen.png) | ![Help Center](stitch_v_gen_ai_creator_suite/help_support/screen.png) |
| [Interactive Code](stitch_v_gen_ai_creator_suite/profile_credits/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/brand_kit/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/help_support/code.html) |

### 📬 9. Feedback & Success States
| Send Feedback | Submission Success |
| :---: | :---: |
| ![Feedback](stitch_v_gen_ai_creator_suite/send_feedback/screen.png) | ![Success](stitch_v_gen_ai_creator_suite/submission_success/screen.png) |
| [Interactive Code](stitch_v_gen_ai_creator_suite/send_feedback/code.html) | [Interactive Code](stitch_v_gen_ai_creator_suite/submission_success/code.html) |

---

## 🛠️ Flutter App Setup & Installation

Follow these steps to run the native Flutter application locally:

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (v3.11.5 or newer)
- [Dart SDK](https://dart.dev/get-started) (v3.11.0 or newer)
- Android Studio / Xcode (for device compilation)

### Getting Started

1.  **Navigate into the Flutter project directory**:
    ```bash
    cd vgen_ai
    ```

2.  **Clean and get dependency packages**:
    ```bash
    flutter clean
    flutter pub get
    ```

3.  **Generate routing & providers**:
    If Riverpod code generation files are missing, run:
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```

4.  **Run the application**:
    Ensure you have an emulator active or a physical device connected:
    ```bash
    flutter run
    ```

---

## 📬 Contact & Support

For additional assistance, feature requests, or custom configurations, please refer to our interactive **[Help Center](stitch_v_gen_ai_creator_suite/help_support/code.html)** page or file a ticket directly in the repository issues tab.

*Made with ⚡ by Yaswanth Kumar*
