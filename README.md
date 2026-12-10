[Br]eaking [Pr]s — Personal Strength & Fitness PWA

Offline-first personal strength telemetry, progressive overload tracking, and private vault synchronization—engineered for zero-friction gym-floor execution and long-term training continuity.

Overview

[Br]eaking [Pr]s is a lightweight, installable Progressive Web App (PWA) designed for personal strength and workout tracking without relying on bloated cloud-only subscriptions or unstable gym-floor connectivity. Built around a custom desert chemistry-lab visual language, it combines fast local-first persistence with optional authenticated cloud backup so your training logs remain fast, private, and resilient across sessions and devices.

Rather than treating workout logging as a passive spreadsheet, the application focuses on actionable session targets, drift-free rest pacing, automated training metrics, and full ownership of your personal training data.

Core Capabilities & Member Experience

1. Gym-Floor Execution & Ergonomics

Ghost Session Targets: Surfaces prior session performance directly alongside active sets to guide progressive overload in real time.

Thumb-Friendly Controls & Plate Math: Built for one-handed interaction between sets with responsive steppers and a barbell plate calculator.

Automatic Set Classification: Categorizes sets cleanly across Warm-up, Normal, and Failure states to keep volume and intensity tracking accurate.

Drift-Proof Rest Timers: Maintains reliable rest countdowns with Screen Wake Lock support and optional audio/haptic cues so screens do not dim or lose track mid-session.

2. Training Analytics & Split Management

Strength & Volume Intelligence: Calculates estimated one-rep max ($\text{e1RM}$), tracks progressive overload trends, and monitors weekly training volume.

Flexible Split Templates: Supports custom rotation templates and split scheduling tailored to individual training frequency and equipment setups.

3. Personalization, Data Ownership & Privacy

Units & Day-1 Readiness: Seamless switching between metric ($\text{kg}$) and imperial ($\text{lb}$) units, plus a one-click demo-data wipe so sample history never skews personal records ($\text{PRs}$).

Local-First & Portable Backups: Stores primary operational data locally on device and supports JSON backup and restore workflows so you are never locked out of your records.

Authenticated Cloud Vault: Optional synchronization backed by Supabase authentication and Row Level Security ($\text{RLS}$) policies so personal data stays isolated to your account.

Architecture & Tech Stack

Layer

Technology

Role

Application Shell

Vanilla HTML5, CSS3, JavaScript

Zero-build client architecture optimized for rapid load times and predictable behavior

Primary Local Storage

IndexedDB (BreakingPrsDB) & localStorage

Instant read/write persistence and offline-first state retention

PWA & Offline Engine

manifest.json, sw.js, App Icons

Standalone home-screen installation and asset caching for offline resilience

Cloud Sync & Auth

Supabase (Auth + Postgres + RLS)

Optional cross-device backup, manual Push ↑ / Pull ↓, and post-workout auto-sync

Deployment

GitHub Pages (with netlify.toml included)

Static HTTPS hosting (https://syedrishwan.github.io/breaking-pr/)

Repository Structure

.
├── index.html              # Core application UI, workout logger, analytics, and vault logic
├── sw.js                   # Service worker for offline caching and PWA lifecycle management
├── manifest.json           # Web app manifest defining display mode, theme, and icons
├── icon.svg                # Scalable vector brand mark
├── icon-192.png            # Standard 192x192 PWA icon
├── icon-512.png            # High-resolution 512x512 PWA icon
├── icon-maskable-512.png   # Maskable icon for adaptive mobile launchers
├── apple-touch-icon.png    # Home-screen icon for iOS / iPadOS
├── supabase-setup.sql      # Database schema and Row Level Security policies for cloud sync
├── netlify.toml            # Optional deployment and header configuration for Netlify
└── README.md               # Project documentation


Getting Started & Deployment

Option A: Use via GitHub Pages

Open the live deployment at https://syedrishwan.github.io/breaking-pr/.

Install to your desktop or mobile home screen via your browser's Install or Add to Home Screen option for standalone (standalone display mode) operation.

Open the Vault tab, clear sample data via Wipe Demo Data & Start Fresh before logging Day-1 workouts, and configure units ($\text{kg}$ / $\text{lb}$) or split templates as needed.

Option B: Self-Host or Fork on GitHub Pages

Clone or fork the repository and keep index.html, sw.js, manifest.json, and the icon assets at the repository root so service worker scope and asset paths resolve cleanly.

In your repository Settings → Pages, configure Build and deployment to deploy from the main branch and / (root) directory.

Verify that /sw.js loads directly over HTTPS and test offline launch behavior after initial caching.

Optional Supabase Cloud Sync Setup

Cloud synchronization is optional; the app functions locally without an external backend. To enable cloud backup and multi-device sync:

Provision Database Schema: Open your Supabase project's SQL Editor, run the statements in supabase-setup.sql to create the user_vault table and enable Row Level Security ($\text{RLS}$), and verify your user account exists under Authentication → Users.

Collect Project Credentials: Retrieve your Supabase Project URL (https://<project-ref>.supabase.co) and your public anon key from your Supabase project settings.

Connect Inside the App:

Navigate to Vault → Supabase Cloud Sync.

Enter your Supabase Project URL, Anon Public Key, Email, and Password.

Select Sign In, then use Push ↑ to upload local data, Pull ↓ to restore from the cloud, or enable Auto-sync to Supabase whenever a workout finishes.

Security & Privacy Notes

Row Level Security ($\text{RLS}$): Ensure supabase-setup.sql is applied so authenticated users can only read and write their own user_vault rows.

Client-Side Keys: Only use the public anon key in the browser client—never place a service_role or secret key in client-side configurations.

Demo Data: Use Wipe Demo Data & Start Fresh prior to beginning real training logs so placeholder 14-day sample lifts do not affect personal records or analytics.
