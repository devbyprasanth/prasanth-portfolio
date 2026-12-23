# Prasanth K — Flutter Developer Portfolio

Hi, I'm **Prasanth K** 👋  
**Flutter & Mobile App Developer** based in Tamil Nadu, India — architecting, optimizing, and shipping production cross-platform applications for **Android, iOS, and Web** at **Piccosoft Software Labs India Private Limited**.

With **3+ years of experience**, I build high-performance apps from a single codebase across E-Commerce, EdTech, Food Delivery, and Recruitment—combining **Clean Architecture**, **BLoC / Riverpod**, real-time messaging, and payment gateways alongside **AI workflow automation** (n8n, RAG, LangChain, Qdrant).

🌐 **Live Portfolio:** [prasanth.pages.dev](https://prasanth.pages.dev)

---

## 🛠️ What I Work With

- **Mobile & Web:** Flutter · Dart · HTML · CSS · JavaScript
- **State & Architecture:** BLoC · Riverpod · Provider · GetX · Clean Architecture · MVVM · MVC
- **Networking & Real-Time:** REST API · JSON · Dio Interceptors & Caching · Socket.IO · WebSockets · XMPP · SQLite · Hive · SharedPreferences
- **Firebase, Payments & Security:** Firebase Auth (OTP) · Crashlytics · Analytics · FCM · Firestore · Razorpay · Cashfree · Google Maps & Places · FreeRASP · Deep Linking
- **AI & Workflow Automation:** n8n · LangChain · RAG · Qdrant · LLMs · Google Gemini AI · AI Agents
- **Store Delivery, Cloud & Analytics:** Google Play Console · Apple App Store Connect · TestFlight · CI/CD · Docker · Cloudflare · Adjust · CleverTap · Microsoft Clarity · Git · GitHub · Figma · Adobe XD

---

## 🚀 Production Apps & AI Systems

| Project | Highlights & Impact |
| --- | --- |
| **E-commerce Application** | Dual buying models (Traditional + Price Negotiation); Razorpay & Cashfree checkout, **~50% app size cut (65 MB → 32 MB)**, FreeRASP security, Lottie gamification (**+10% engagement**), and Adjust / CleverTap / Clarity (**+30% retention**). |
| **School Management Application** | 4-app EdTech ecosystem (Students, Parents, Teachers, Admins) across **15+ modules**, with 3D visualizations & educational games (WebView) and Socket.IO / WebSockets / XMPP real-time chat. |
| **Restaurant & Food Delivery App** | Multi-branch ordering (**5+ branches**) with Google Maps location checks, Firebase OTP auth, Analytics, and Crashlytics (**99.5% crash-free**). |
| **Job Portal & Recruitment App** | Dual-role Candidate & Recruiter platform with role-based authentication and real-time 1:1 & group chat using Socket.IO and WebSockets. |
| **AI Company Assistant *(Internal R&D)*** | Flutter chat client + **n8n + RAG + LangChain + Qdrant + Google Gemini AI** pipeline querying **10+ company policy PDFs** for instant HR & shift answers. |
| **AI Workflow Automation *(Internal R&D)*** | Automated candidate resume screening, duplicate application detection, and HR notification emails built with **n8n + LLMs**. |

---

## 💼 Experience & Education

- **Software Developer** — *Piccosoft Software Labs India Private Limited* (`Jul 2025 – Dec 2026`)
- **Associate Software Developer** — *Piccosoft Software Labs India Private Limited* (`Nov 2023 – Jun 2025`)
- **Master of Computer Applications (MCA)** — *Bharath University* (`2021 – 2023`, `93%`)
- **Bachelor of Computer Applications (BCA)** — *Thiruvalluvar University* (`2018 – 2021`, `75%`)
- 🏆 **1st Prize — Web Designing Competition** (Symposium, King's Engineering College, May 2023)

---

## 🤝 Connect With Me

- 🌐 **Portfolio:** [prasanth.pages.dev](https://prasanth.pages.dev)
- 💼 **LinkedIn:** [linkedin.com/in/prasanth-mca](https://linkedin.com/in/prasanth-mca)
- 🧑‍💻 **GitHub:** [github.com/devbyprasanth](https://github.com/devbyprasanth)
- 📧 **Email:** [prasanthvj2222@gmail.com](mailto:prasanthvj2222@gmail.com)

---

## 🧩 About This Portfolio Codebase (`prasanth-portfolio`)

This repository contains the responsive **Flutter Web, Android, and iOS** source code powering [prasanth.pages.dev](https://prasanth.pages.dev), structured with **Feature-First Clean Architecture** and **BLoC/Cubit**.

### Key App Features
- **Instant Dark / Light Mode** powered by `ThemeCubit`
- **Interactive Sections:** Hero Banner, Production & AI Projects modal details, Categorized Skills, Experience & Education timeline, and Contact links
- **Embedded PDF Resume Viewer:** In-app modal & Web PDF preview ([`PRASANTH_K.pdf`](assets/resume/PRASANTH_K.pdf))
- **Fast Startup & Scroll:** Lightweight startup splash overlay and responsive multi-platform layout

### Clean Architecture Structure
```text
lib/
├── main.dart                                  # App entry point + MultiBlocProvider
├── core/
│   ├── constants/                             # Asset paths
│   ├── dependency_injection/                  # InjectionContainer wiring repositories & BLoCs
│   ├── theme/                                 # Light/Dark themes & color tokens
│   ├── utils/                                 # External link launcher
│   └── widgets/                               # Shared UI & hover/glow effects
└── features/
    ├── portfolio/                             # domain / data / presentation (BLoC, Cubit, pages, widgets)
    ├── resume/                                # Embedded PDF resume modal & web viewer
    ├── contact/                               # Contact cubit & action cards
    └── splash/                                # Lightweight startup splash overlay
```

### Getting Started
```bash
flutter pub get
flutter run
```

Build release web bundle:
```bash
flutter build web --release
```
