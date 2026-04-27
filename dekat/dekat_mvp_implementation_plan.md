# Dekat MVP Implementation Plan

> **For agentic workers:** REQUIRED: Use superpowers:subagent-driven-development (if subagents available) or superpowers:executing-plans to implement this plan. Steps use checkbox (`- [ ]`) syntax for tracking.
>
> **Current phase:** Functional MVP foundation is mostly implemented through Chunk 6, plus Task 17 settings. We are currently between **Chunk 7: Persistence** and **Chunk 7/20: Visual Polish**. The next recommended product step is visual polish; the next technical step is local persistence.

## Phase Status Snapshot

- [x] **Chunk 1: Project Skeleton and App Shell** — implementation and build done; commits pending.
- [x] **Chunk 2: Design System and Reusable Components** — implementation and previews done; commits pending.
- [x] **Chunk 3: Onboarding** — implementation done through main app entry; commits pending.
- [ ] **Chunk 4: Home and Presence Loop** — mostly implemented; suggested action card, `Not ignoring you` ping, and haptic feedback remain.
- [x] **Chunk 5: Daily Check-In** — form, submission, success state, and Home reflection implemented; commit pending.
- [x] **Chunk 6: Us Space and Countdown** — countdown, invite status, shared plan, mini mission, and meet-date editing implemented; commit pending.
- [ ] **Chunk 7: Settings, Persistence, and Polish** — settings implemented; persistence, accessibility pass, visual polish, dark mode QA, and small-device QA remain.
- [ ] **Chunk 8: Verification and Handoff** — not started beyond `git diff --check`.

**Goal:** Build the focused MVP of **Dekat**, an iOS SwiftUI presence app for LDR couples, with onboarding, daily emotional check-in, presence pings, partner status, countdown, and a simple shared `Us` space.

**Architecture:** Use a small MV-style SwiftUI architecture with focused models, reusable design components, local in-memory/mock data first, then local persistence. Keep the first coding pass lightweight: 3 tabs only (`Home`, `Check-In`, `Us`) and no backend, no dedicated Pings tab, no weekly reflection screen.

**Tech Stack:** SwiftUI, Swift, Xcode project `dekat.xcodeproj`, SF Symbols, native `TabView`, `NavigationStack`, `DatePicker`, local mock data, later `UserDefaults` or SwiftData for persistence.

---

## Source Documents

- Product brief: `dekat/ldr_presence_app_overview_planning.md`
- Current entry app file: `dekat/dekatApp.swift`
- Current starter view: `dekat/ContentView.swift`

## MVP Product Loop

1. User gives short emotional context through check-in.
2. Partner status appears clearly on Home.
3. User sends a small presence ping with one tap.
4. Countdown reminds both people that the distance is moving toward a meeting.

The MVP should feel useful in under 30 seconds after opening the app.

## Scope Boundaries

Build in MVP:

- Onboarding with name, partner name, relationship setup, invite/join placeholder, meet-again date.
- Main tab structure with `Home`, `Check-In`, and `Us`.
- Daily emotional check-in.
- Presence ping controls inside Home.
- Partner status card.
- Countdown and weekly mini mission.
- Mock data and basic local state.
- Light/dark mode, Dynamic Type, accessibility labels, and basic polish.

Do not build in first pass:

- Full chat.
- Backend or CloudKit sync.
- Dedicated `Pings` tab.
- Dedicated `Countdown` tab.
- Weekly reflection screen.
- Repair mode.
- AI-generated conversation.
- Location tracking.
- Payment.
- App Intents, widgets, Apple Watch, or SharePlay.

---

## File Map

Create these folders:

- `dekat/Models/`
- `dekat/DesignSystem/`
- `dekat/DesignSystem/Components/`
- `dekat/DesignSystem/Modifiers/`
- `dekat/Views/AppShell/`
- `dekat/Views/Onboarding/`
- `dekat/Views/Home/`
- `dekat/Views/CheckIn/`
- `dekat/Views/Us/`
- `dekat/Views/Settings/`
- `dekat/State/`
- `dekat/Utilities/`

Create these files:

- `dekat/Models/AppUser.swift` — user profile model.
- `dekat/Models/Couple.swift` — couple space and invite code model.
- `dekat/Models/DailyCheckIn.swift` — daily emotional check-in model.
- `dekat/Models/PresencePing.swift` — one-tap presence signal model.
- `dekat/Models/Enums.swift` — `Mood`, `EmotionalNeed`, `AvailabilityStatus`, `PresencePingType`.
- `dekat/DesignSystem/AppColors.swift` — semantic colors and gradients.
- `dekat/DesignSystem/AppSpacing.swift` — shared spacing constants.
- `dekat/DesignSystem/Components/PrimaryButton.swift` — reusable primary CTA.
- `dekat/DesignSystem/Components/MoodChip.swift` — selectable mood chip.
- `dekat/DesignSystem/Components/PartnerStatusCard.swift` — partner emotional status display.
- `dekat/DesignSystem/Components/CountdownCard.swift` — meet-again countdown card.
- `dekat/DesignSystem/Components/PresencePingButton.swift` — compact one-tap ping button.
- `dekat/DesignSystem/Modifiers/CardModifier.swift` — shared soft card styling.
- `dekat/State/AppState.swift` — app-level local state and actions.
- `dekat/Utilities/DateHelper.swift` — date and countdown helpers.
- `dekat/Utilities/InviteCodeGenerator.swift` — simple invite code generator.
- `dekat/Utilities/MockData.swift` — starter mock user, partner, check-in, and pings.
- `dekat/Views/AppShell/MainTabView.swift` — 3-tab app shell.
- `dekat/Views/Onboarding/WelcomeView.swift` — value proposition.
- `dekat/Views/Onboarding/OnboardingNameView.swift` — user name and partner name.
- `dekat/Views/Onboarding/OnboardingRelationshipView.swift` — create or join choice.
- `dekat/Views/Onboarding/PartnerInviteView.swift` — generated invite code placeholder.
- `dekat/Views/Onboarding/JoinPartnerView.swift` — invite code input placeholder.
- `dekat/Views/Onboarding/MeetAgainSetupView.swift` — meet-again date setup.
- `dekat/Views/Home/HomeView.swift` — primary daily presence surface.
- `dekat/Views/CheckIn/DailyCheckInView.swift` — check-in form and submit behavior.
- `dekat/Views/Us/UsView.swift` — countdown, invite status, shared plan.
- `dekat/Views/Settings/SettingsView.swift` — lightweight relationship and privacy settings.

Modify these files:

- `dekat/dekatApp.swift` — inject `AppState`.
- `dekat/ContentView.swift` — route between onboarding and `MainTabView`.

---

## Chunk 1: Project Skeleton and App Shell

### Task 1: Create Folder Structure

**Files:**
- Create folders listed in `File Map`.

- [x] **Step 1: Create folders**

Run:

```bash
mkdir -p dekat/Models dekat/DesignSystem/Components dekat/DesignSystem/Modifiers dekat/Views/AppShell dekat/Views/Onboarding dekat/Views/Home dekat/Views/CheckIn dekat/Views/Us dekat/Views/Settings dekat/State dekat/Utilities
```

- [x] **Step 2: Verify folders exist**

Run:

```bash
find dekat -maxdepth 3 -type d | sort
```

Expected: output includes all folders above.

- [ ] **Step 3: Commit**

```bash
git add dekat
git commit -m "chore: add dekat mvp folder structure"
```

### Task 2: Add Core Models and Enums

**Files:**
- Create: `dekat/Models/AppUser.swift`
- Create: `dekat/Models/Couple.swift`
- Create: `dekat/Models/DailyCheckIn.swift`
- Create: `dekat/Models/PresencePing.swift`
- Create: `dekat/Models/Enums.swift`

- [x] **Step 1: Add enum definitions**

Create `dekat/Models/Enums.swift` with `Mood`, `EmotionalNeed`, `AvailabilityStatus`, and `PresencePingType`. Each enum should conform to `String`, `Codable`, `CaseIterable`, and `Identifiable`.

- [x] **Step 2: Add model definitions**

Create the four model files using `Identifiable` and `Codable`. Use mutable properties where app state will update values.

- [x] **Step 3: Build**

Run:

```bash
/usr/bin/env DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer xcodebuild -project dekat.xcodeproj -scheme dekat -destination 'generic/platform=iOS' -derivedDataPath /tmp/dekat-derived CODE_SIGNING_ALLOWED=NO build
```

Expected: build succeeds.

- [ ] **Step 4: Commit**

```bash
git add dekat/Models
git commit -m "feat: add core dekat models"
```

### Task 3: Add App State and Mock Data

**Files:**
- Create: `dekat/State/AppState.swift`
- Create: `dekat/Utilities/MockData.swift`
- Create: `dekat/Utilities/DateHelper.swift`
- Create: `dekat/Utilities/InviteCodeGenerator.swift`

- [x] **Step 1: Add helper utilities**

Implement:

- `DateHelper.daysUntil(_:)`
- `DateHelper.formattedCountdownDate(_:)`
- `InviteCodeGenerator.generate()`

- [x] **Step 2: Add mock data**

Create mock `AppUser`, `Couple`, latest partner `DailyCheckIn`, and recent `PresencePing` values.

- [x] **Step 3: Add `AppState`**

`AppState` should be `@Observable` if deployment target supports Observation, otherwise `ObservableObject`. It should hold onboarding completion, current user, couple, latest check-ins, recent pings, and selected meet-again date.

- [x] **Step 4: Add state actions**

Add methods:

- `completeOnboarding(userName:partnerName:meetAgainDate:)`
- `submitCheckIn(mood:energyLevel:emotionalNeed:availabilityStatus:note:)`
- `sendPing(_:)`
- `updateMeetAgainDate(_:)`

- [x] **Step 5: Build**

Run the same `xcodebuild` command from Task 2.

- [ ] **Step 6: Commit**

```bash
git add dekat/State dekat/Utilities
git commit -m "feat: add local app state and mock data"
```

### Task 4: Replace Starter Entry Flow

**Files:**
- Modify: `dekat/dekatApp.swift`
- Modify: `dekat/ContentView.swift`
- Create: `dekat/Views/AppShell/MainTabView.swift`

- [x] **Step 1: Inject app state**

Update `dekatApp` so the root window owns a single `AppState` and passes it into the SwiftUI environment.

- [x] **Step 2: Update `ContentView`**

Show onboarding when onboarding is incomplete. Show `MainTabView` after onboarding is complete.

- [x] **Step 3: Create `MainTabView`**

Add 3 tabs:

- `Home`
- `Check-In`
- `Us`

Use SF Symbols: `house.fill`, `heart.text.square.fill`, `person.2.fill`.

- [x] **Step 4: Temporarily add placeholder screens**

If the real screens are not built yet, use simple placeholders that compile.

- [x] **Step 5: Build and run**

Run:

```bash
/usr/bin/env DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer xcodebuild -project dekat.xcodeproj -scheme dekat -destination 'generic/platform=iOS' -derivedDataPath /tmp/dekat-derived CODE_SIGNING_ALLOWED=NO build
```

Expected: build succeeds.

- [ ] **Step 6: Commit**

```bash
git add dekat/dekatApp.swift dekat/ContentView.swift dekat/Views/AppShell/MainTabView.swift
git commit -m "feat: add main app shell"
```

---

## Chunk 2: Design System and Reusable Components

### Task 5: Add Design Tokens

**Files:**
- Create: `dekat/DesignSystem/AppColors.swift`
- Create: `dekat/DesignSystem/AppSpacing.swift`

- [x] **Step 1: Define semantic colors**

Add warm, calm colors using semantic names:

- `background`
- `surface`
- `surfaceElevated`
- `primaryText`
- `secondaryText`
- `coral`
- `lavender`
- `calmBlue`
- `connectedGreen`

Use `Color` values that work in light and dark mode.

- [x] **Step 2: Define spacing**

Add spacing constants:

- `xs = 4`
- `sm = 8`
- `md = 12`
- `lg = 16`
- `xl = 24`
- `xxl = 32`

- [x] **Step 3: Build**

Run the project build.

- [ ] **Step 4: Commit**

```bash
git add dekat/DesignSystem/AppColors.swift dekat/DesignSystem/AppSpacing.swift
git commit -m "feat: add dekat design tokens"
```

### Task 6: Add Card and Button Components

**Files:**
- Create: `dekat/DesignSystem/Modifiers/CardModifier.swift`
- Create: `dekat/DesignSystem/Components/PrimaryButton.swift`
- Create: `dekat/DesignSystem/Components/PresencePingButton.swift`

- [x] **Step 1: Add card modifier**

Create a soft card modifier with rounded corners, subtle shadow, readable contrast, and no excessive decoration.

- [x] **Step 2: Add primary button**

Create `PrimaryButton` with title, optional SF Symbol, disabled state, and full-width default layout.

- [x] **Step 3: Add presence ping button**

Create compact button for one-tap pings. It should support icon, title, tint, and action.

- [x] **Step 4: Add previews**

Each component should have a SwiftUI preview.

- [ ] **Step 5: Build and commit** *(build done, commit pending)*

Run the project build, then:

```bash
git add dekat/DesignSystem
git commit -m "feat: add core reusable components"
```

### Task 7: Add Domain Cards and Chips

**Files:**
- Create: `dekat/DesignSystem/Components/MoodChip.swift`
- Create: `dekat/DesignSystem/Components/PartnerStatusCard.swift`
- Create: `dekat/DesignSystem/Components/CountdownCard.swift`

- [x] **Step 1: Build `MoodChip`**

Support selected and unselected states. Include text labels; do not rely on color only.

- [x] **Step 2: Build `PartnerStatusCard`**

Show partner name, mood, energy, availability, and a gentle interpretation line.

- [x] **Step 3: Build `CountdownCard`**

Show days remaining, meet-again date, and one weekly mission.

- [x] **Step 4: Add previews using mock data**

Each component should preview in light and dark mode if practical.

- [ ] **Step 5: Build and commit** *(build done, commit pending)*

Run the project build, then:

```bash
git add dekat/DesignSystem/Components
git commit -m "feat: add dekat relationship cards"
```

---

## Chunk 3: Onboarding

### Task 8: Build Welcome and Name Screens

**Files:**
- Create: `dekat/Views/Onboarding/WelcomeView.swift`
- Create: `dekat/Views/Onboarding/OnboardingNameView.swift`
- Modify: `dekat/ContentView.swift`

- [x] **Step 1: Build `WelcomeView`**

Use concise copy:

- Title: `Dekat`
- Subtitle: `Jauh tempatnya, dekat rasanya.`
- Supporting copy: `Beri konteks kecil supaya pasanganmu tahu kamu sedang bagaimana.`

- [x] **Step 2: Build `OnboardingNameView`**

Collect user name and partner name. Keep the form short and friendly.

- [x] **Step 3: Wire screen progression**

Use local onboarding state inside an onboarding container or `ContentView`.

- [ ] **Step 4: Build and commit** *(build done, commit pending)*

Run the project build, then:

```bash
git add dekat/Views/Onboarding dekat/ContentView.swift
git commit -m "feat: add welcome and name onboarding"
```

### Task 9: Build Relationship Setup Screens

**Files:**
- Create: `dekat/Views/Onboarding/OnboardingRelationshipView.swift`
- Create: `dekat/Views/Onboarding/PartnerInviteView.swift`
- Create: `dekat/Views/Onboarding/JoinPartnerView.swift`

- [x] **Step 1: Build create/join choice**

Let user choose:

- `Create our space`
- `Join with code`

- [x] **Step 2: Build invite screen**

Show a generated invite code and explain that real sync will come later.

- [x] **Step 3: Build join screen**

Allow invite code input. For MVP prototype, accept any non-empty code.

- [ ] **Step 4: Build and commit** *(build done, commit pending)*

Run the project build, then:

```bash
git add dekat/Views/Onboarding
git commit -m "feat: add relationship setup onboarding"
```

### Task 10: Build Meet-Again Setup and Finish Onboarding

**Files:**
- Create: `dekat/Views/Onboarding/MeetAgainSetupView.swift`
- Modify: `dekat/ContentView.swift`
- Modify: `dekat/State/AppState.swift`

- [x] **Step 1: Build date setup screen**

Use native `DatePicker`. Allow user to skip if they do not know the date yet.

- [x] **Step 2: Finish onboarding**

Call `completeOnboarding` with user name, partner name, and meet-again date.

- [x] **Step 3: Land on `MainTabView`**

After completion, show the main app.

- [ ] **Step 4: Build and commit** *(build done, commit pending)*

Run the project build, then:

```bash
git add dekat/Views/Onboarding dekat/ContentView.swift dekat/State/AppState.swift
git commit -m "feat: complete onboarding flow"
```

---

## Chunk 4: Home and Presence Loop

### Task 11: Build Home View

**Files:**
- Create: `dekat/Views/Home/HomeView.swift`
- Modify: `dekat/Views/AppShell/MainTabView.swift`

- [ ] **Step 1: Add Home layout** *(mostly done; suggested action card still missing)*

Home should show:

- Greeting.
- Partner status card.
- Today's emotional summary.
- Quick presence ping buttons.
- Countdown card.
- Suggested action card.

- [x] **Step 2: Use real mock state**

Read data from `AppState`, not hard-coded local constants inside the view.

- [x] **Step 3: Keep Home scannable**

Use a vertical `ScrollView`, clear spacing, and compact sections. Avoid giant hero text inside the app surface.

- [ ] **Step 4: Build and commit** *(build done, commit pending)*

Run the project build, then:

```bash
git add dekat/Views/Home dekat/Views/AppShell/MainTabView.swift
git commit -m "feat: add home presence dashboard"
```

### Task 12: Add Presence Ping Interaction

**Files:**
- Modify: `dekat/Views/Home/HomeView.swift`
- Modify: `dekat/State/AppState.swift`
- Modify: `dekat/Models/PresencePing.swift`

- [ ] **Step 1: Add ping actions** *(`Not ignoring you` ping still missing)*

Support these pings first:

- `Thinking of you`
- `Virtual hug`
- `Proud of you`
- `Call tonight?`
- `Not ignoring you`

- [x] **Step 2: Add visual feedback**

After sending, show a short confirmation such as `Sent to Dio`.

- [ ] **Step 3: Add haptic feedback**

Use native sensory feedback when available. Keep it light.

- [ ] **Step 4: Build and commit** *(build done, commit pending)*

Run the project build, then:

```bash
git add dekat/Views/Home/HomeView.swift dekat/State/AppState.swift dekat/Models/PresencePing.swift
git commit -m "feat: add one tap presence pings"
```

---

## Chunk 5: Daily Check-In

### Task 13: Build Check-In Form

**Files:**
- Create: `dekat/Views/CheckIn/DailyCheckInView.swift`
- Modify: `dekat/Views/AppShell/MainTabView.swift`

- [x] **Step 1: Add mood picker**

Use `MoodChip` for all mood options.

- [x] **Step 2: Add energy slider**

Use a 1-5 energy scale with accessible labels.

- [x] **Step 3: Add emotional need selector**

Use clear options from the product brief.

- [x] **Step 4: Add availability selector**

Use empathetic copy such as `Low energy, not ignoring you`.

- [x] **Step 5: Add optional note**

Keep note optional and short.

- [ ] **Step 6: Build and commit** *(build done, commit pending)*

Run the project build, then:

```bash
git add dekat/Views/CheckIn dekat/Views/AppShell/MainTabView.swift
git commit -m "feat: add daily check in form"
```

### Task 14: Submit Check-In and Reflect on Home

**Files:**
- Modify: `dekat/Views/CheckIn/DailyCheckInView.swift`
- Modify: `dekat/Views/Home/HomeView.swift`
- Modify: `dekat/State/AppState.swift`

- [x] **Step 1: Submit to `AppState`**

Call `submitCheckIn` with selected values.

- [x] **Step 2: Show success state**

Copy: `Pasanganmu akan lebih mengerti harimu sekarang.`

- [x] **Step 3: Reflect latest status on Home**

Home should update partner or user daily summary from the latest check-in.

- [ ] **Step 4: Build and commit** *(build done, commit pending)*

Run the project build, then:

```bash
git add dekat/Views/CheckIn dekat/Views/Home dekat/State/AppState.swift
git commit -m "feat: connect daily check in to home"
```

---

## Chunk 6: Us Space and Countdown

### Task 15: Build Us View

**Files:**
- Create: `dekat/Views/Us/UsView.swift`
- Modify: `dekat/Views/AppShell/MainTabView.swift`

- [x] **Step 1: Add countdown section**

Use `CountdownCard` with days remaining and meet-again date.

- [x] **Step 2: Add invite status**

Show invite code or paired state. In prototype, clearly communicate that pairing is simulated.

- [x] **Step 3: Add shared plan section**

Use a small placeholder such as `One thing we want to do when we meet`.

- [x] **Step 4: Add mini mission**

Example: `This week, choose one thing you want to do together.`

- [ ] **Step 5: Build and commit** *(build done, commit pending)*

Run the project build, then:

```bash
git add dekat/Views/Us dekat/Views/AppShell/MainTabView.swift
git commit -m "feat: add shared us space"
```

### Task 16: Allow Meet Date Update

**Files:**
- Modify: `dekat/Views/Us/UsView.swift`
- Modify: `dekat/State/AppState.swift`
- Modify: `dekat/Utilities/DateHelper.swift`

- [x] **Step 1: Add edit date control**

Use a native sheet with `DatePicker`.

- [x] **Step 2: Update countdown**

Call `updateMeetAgainDate` and verify Home and Us update.

- [x] **Step 3: Handle no date**

If no meet-again date exists, show gentle empty state: `Belum ada tanggal bertemu. Kita bisa isi nanti.`

- [ ] **Step 4: Build and commit** *(build done, commit pending)*

Run the project build, then:

```bash
git add dekat/Views/Us dekat/State/AppState.swift dekat/Utilities/DateHelper.swift
git commit -m "feat: allow meet date updates"
```

---

## Chunk 7: Settings, Persistence, and Polish

### Task 17: Add Lightweight Settings

**Files:**
- Create: `dekat/Views/Settings/SettingsView.swift`
- Modify: `dekat/Views/Us/UsView.swift`

- [x] **Step 1: Add settings access**

Link settings from `UsView`, not as a separate tab.

- [x] **Step 2: Show relationship info**

Display user name, partner name, invite code, and privacy notes.

- [x] **Step 3: Add reset prototype action**

Allow resetting local prototype data behind a confirmation dialog.

- [ ] **Step 4: Build and commit** *(build done, commit pending)*

Run the project build, then:

```bash
git add dekat/Views/Settings dekat/Views/Us/UsView.swift
git commit -m "feat: add lightweight settings"
```

### Task 18: Add Local Persistence

**Files:**
- Modify: `dekat/State/AppState.swift`

- [ ] **Step 1: Choose persistence mechanism**

Use `UserDefaults` with `Codable` first unless SwiftData is explicitly needed. This MVP does not need a database yet.

- [ ] **Step 2: Save app state**

Persist onboarding completion, user, couple, check-ins, pings, and meet-again date.

- [ ] **Step 3: Load app state on launch**

Initialize from persisted values, falling back to `MockData`.

- [ ] **Step 4: Test relaunch behavior**

Run on simulator, complete onboarding, stop app, launch again, and verify the app opens to Home.

- [ ] **Step 5: Build and commit**

Run the project build, then:

```bash
git add dekat/State/AppState.swift
git commit -m "feat: persist local prototype state"
```

### Task 19: Accessibility and Dynamic Type Pass

**Files:**
- Modify: all created SwiftUI view/component files as needed.

- [ ] **Step 1: Add accessibility labels**

Add labels for mood chips, ping buttons, countdown, and controls.

- [ ] **Step 2: Check tap targets**

Buttons and chips should be comfortable on iPhone SE.

- [ ] **Step 3: Avoid color-only meaning**

Mood and status indicators must include text.

- [ ] **Step 4: Check Dynamic Type**

Use scalable text styles. Avoid fixed text heights.

- [ ] **Step 5: Build and commit**

Run the project build, then:

```bash
git add dekat
git commit -m "fix: improve accessibility and dynamic type"
```

### Task 20: Visual Polish and Empty States

**Files:**
- Modify: `dekat/Views/Home/HomeView.swift`
- Modify: `dekat/Views/CheckIn/DailyCheckInView.swift`
- Modify: `dekat/Views/Us/UsView.swift`
- Modify: design system components as needed.

- [ ] **Step 1: Add empty states** *(partially done; missing meet date and no check-in states exist, no recent pings state still needs review)*

Handle missing meet date, no recent pings, and no check-in yet.

- [ ] **Step 2: Add gentle transitions** *(partially done; check-in success and ping confirmation exist, countdown transition still needs polish)*

Use subtle animation for check-in submitted state, ping sent confirmation, and countdown date changes.

- [ ] **Step 3: Verify dark mode**

Run previews or simulator in dark mode and check contrast.

- [ ] **Step 4: Verify small device layout**

Run on iPhone SE simulator and check text wrapping.

- [ ] **Step 5: Build and commit**

Run the project build, then:

```bash
git add dekat
git commit -m "polish: refine mvp screens and empty states"
```

---

## Chunk 8: Verification and Handoff

### Task 21: Full Build Verification

**Files:**
- No new files expected.

- [ ] **Step 1: Clean build**

Run:

```bash
/usr/bin/env DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer xcodebuild -project dekat.xcodeproj -scheme dekat -destination 'generic/platform=iOS' -derivedDataPath /tmp/dekat-derived CODE_SIGNING_ALLOWED=NO clean build
```

Expected: build succeeds.

- [x] **Step 2: Check git diff**

Run:

```bash
git status --short
git diff --check
```

Expected: no whitespace errors.

### Task 22: Manual QA Checklist

- [ ] First launch shows onboarding.
- [ ] User can enter user name and partner name.
- [ ] User can create or join a relationship space.
- [ ] User can set or skip meet-again date.
- [ ] User lands on Home after onboarding.
- [ ] Home shows partner status, quick pings, countdown, and suggested action.
- [ ] Sending ping creates visible feedback.
- [ ] Check-In tab allows mood, energy, need, availability, and note.
- [ ] Submitted check-in affects app state.
- [ ] Us tab shows countdown, invite status, shared plan, and mini mission.
- [ ] Settings can be opened from Us.
- [ ] App survives relaunch after persistence is added.
- [ ] UI works in light mode and dark mode.
- [ ] UI works on iPhone SE and Pro Max sizes.
- [ ] VoiceOver labels exist for important controls.

### Task 23: Post-MVP Backlog

Do these only after the MVP loop feels useful:

- Weekly reflection.
- Dedicated Pings tab.
- Dedicated Countdown tab.
- Dedicated Profile tab.
- CloudKit partner sync.
- Real push notifications.
- Voice letters.
- Repair mode.
- Widgets.
- App Intents.

---

## Done Criteria

The MVP is ready for early TestFlight/prototype feedback when:

- The app builds cleanly.
- The user can complete onboarding.
- The user can submit a daily check-in.
- The user can send a presence ping.
- The user can see partner context on Home.
- The user can view and update the meet-again countdown.
- State persists across relaunch.
- The UI feels warm, native, non-flat, and not childish.
- The app avoids guilt, scoring, streak pressure, and surveillance-like behavior.
