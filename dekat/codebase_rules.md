# Dekat Codebase Rules

Dokumen ini adalah aturan kerja untuk menjaga codebase **Dekat** tetap konsisten, kecil, dan tidak redundant selama MVP dibangun.

## 1. Source of Truth

Gunakan urutan dokumen berikut saat mengambil keputusan:

1. `ldr_presence_app_overview_planning.md` untuk arah produk, positioning, tone, dan scope.
2. `dekat_mvp_implementation_plan.md` untuk urutan coding.
3. `codebase_rules.md` untuk aturan teknis dan konsistensi penulisan codebase.

Jika ada konflik, prioritaskan product brief untuk keputusan produk dan dokumen ini untuk keputusan teknis.

## 2. MVP Boundary

MVP hanya fokus pada loop:

> User memberi konteks emosional kecil, partner memahami kondisi itu, lalu bisa merespons dengan tanda hadir ringan.

Build dalam MVP:

- Onboarding singkat.
- Main tab: `Home`, `Check-In`, `Us`.
- Daily emotional check-in.
- Presence ping di Home.
- Partner status di Home.
- Meet-again countdown.
- Local app state dan local persistence.

Jangan build dulu:

- Full chat.
- Backend atau CloudKit.
- Dedicated `Pings` tab.
- Dedicated `Countdown` tab.
- Weekly reflection screen.
- Repair mode.
- AI assistant.
- Location tracking.
- Relationship score, streak pressure, atau surveillance-like feature.

## 3. Folder Responsibilities

Setiap folder harus punya tanggung jawab jelas:

- `Models/`: value types, enums, dan data shape. Tidak boleh berisi UI, persistence, network, atau business flow.
- `State/`: state aplikasi dan mutation methods. Untuk sekarang, pusat shared state adalah `AppState`.
- `Utilities/`: helper murni seperti date formatting, invite code, atau mock data. Hindari dependency ke SwiftUI kecuali benar-benar perlu.
- `DesignSystem/`: warna, spacing, modifiers, dan reusable components lintas screen.
- `Views/AppShell/`: root navigation, tab structure, dan shell app.
- `Views/Onboarding/`: onboarding-only screens.
- `Views/Home/`: Home surface dan subview yang hanya dipakai Home.
- `Views/CheckIn/`: daily check-in flow.
- `Views/Us/`: shared relationship space, countdown, invite status, shared plan.
- `Views/Settings/`: lightweight settings dan prototype reset.

Jangan membuat folder baru sebelum ada kebutuhan nyata yang tidak cocok dengan folder di atas.

## 4. File Rules

Gunakan satu tipe utama per file.

Contoh:

- `HomeView.swift` berisi `HomeView` dan private subviews kecil yang hanya dipakai Home.
- `CountdownCard.swift` berisi `CountdownCard` karena dipakai lintas screen.
- `Enums.swift` boleh berisi beberapa enum domain yang kecil dan saling terkait.

Jangan membuat file `Helpers.swift`, `Extensions.swift`, atau `Components.swift` yang terlalu umum. Nama file harus menjelaskan isi spesifiknya.

## 5. SwiftUI State Rules

Gunakan state paling sempit yang cukup:

- `@State` untuk state lokal satu view.
- `@Binding` saat child view perlu mengubah value milik parent.
- `@EnvironmentObject AppState` hanya untuk screen yang perlu membaca atau mengubah shared app state.
- `ObservableObject` dan `@Published` untuk shared state selama build CLI masih lebih stabil daripada macro Observation.

Semua perubahan shared state harus lewat method di `AppState`, misalnya:

- `completeOnboarding(...)`
- `submitCheckIn(...)`
- `sendPing(...)`
- `updateMeetAgainDate(...)`

Jangan mengubah array atau model shared langsung dari view jika logic-nya mulai lebih dari satu baris. Pindahkan ke method `AppState`.

## 6. View Composition Rules

Prioritas komposisi:

1. Tulis langsung di screen jika hanya dipakai sekali dan masih mudah dibaca.
2. Extract menjadi `private var` atau `private struct` di file yang sama jika view mulai panjang.
3. Pindahkan ke `DesignSystem/Components/` hanya jika dipakai oleh dua screen atau lebih, atau jelas merupakan reusable UI primitive.

Jangan membuat reusable component terlalu cepat. Reusable yang salah lebih mahal daripada sedikit duplikasi yang jelas.

## 7. Design System Rules

Gunakan design system untuk styling umum:

- Warna pakai `AppColors`.
- Spacing pakai `AppSpacing`.
- Card surface pakai `.dekatCard()`.
- Primary CTA pakai `PrimaryButton`.
- Mood selector pakai `MoodChip`.
- Presence ping pakai `PresencePingButton`.
- Countdown pakai `CountdownCard`.
- Partner status pakai `PartnerStatusCard`.

Hindari hardcoded color dan spacing di banyak tempat. Jika sebuah nilai visual dipakai berulang, pindahkan ke design system.

## 8. Copywriting Rules

Tone app harus:

- Calm.
- Empathetic.
- Supportive.
- Tidak menggurui.
- Tidak cheesy berlebihan.
- Tidak toxic-positive.

Hindari copy yang menyalahkan:

- Jangan pakai "failed".
- Jangan pakai "ignored you".
- Jangan pakai "relationship score".
- Jangan membuat user merasa wajib check-in setiap hari.

Copy yang baik memberi konteks, bukan menghakimi.

## 9. Naming Rules

Gunakan nama yang spesifik dan dekat dengan domain:

- `DailyCheckIn`, bukan `Entry`.
- `PresencePing`, bukan `Message`.
- `AvailabilityStatus`, bukan `Status`.
- `EmotionalNeed`, bukan `Need`.
- `meetAgainDate`, bukan `date`.

Untuk computed display text di enum, gunakan property seperti:

- `title`
- `symbolName`
- `gentleCopy`
- `partnerGuidance`

Jangan menyebar string display enum di banyak view.

## 10. No Redundancy Rules

Sebelum menambah code baru, cek:

1. Apakah component/helper/model sudah ada?
2. Apakah ini bisa menjadi private subview lokal?
3. Apakah ini benar-benar reusable lintas screen?
4. Apakah fitur ini masih masuk MVP?

Gunakan `rg` sebelum membuat tipe baru:

```bash
rg "TypeOrConceptName" dekat
```

Jika logic atau UI muncul tiga kali, extract. Jika baru muncul dua kali, pertimbangkan extract hanya jika bentuknya benar-benar sama.

## 11. Model Rules

Models harus:

- `Identifiable` jika ditampilkan di list atau `ForEach`.
- `Codable` jika akan disimpan.
- `Equatable` jika perlu dibandingkan di UI.
- Punya initializer yang memberi default aman.

Models tidak boleh:

- Import SwiftUI.
- Menyimpan formatting UI kompleks.
- Menjalankan side effect.

Display helper ringan di enum boleh, seperti `title` dan `symbolName`.

## 12. AppState Rules

`AppState` boleh menyimpan:

- Onboarding completion.
- Current user.
- Couple.
- Check-ins.
- Recent pings.
- Last sent ping.
- Meet-again date melalui `Couple`.

`AppState` tidak boleh menjadi tempat semua hal selamanya. Jika nanti ada persistence, notification, atau sync logic yang besar, pecah menjadi service terpisah.

Untuk sekarang, keep simple. Jangan membuat repository/service layer sebelum local MVP flow stabil.

## 13. Persistence Rules

Untuk MVP, gunakan local persistence ringan terlebih dahulu.

Urutan preferensi:

1. `UserDefaults` + `Codable` untuk prototype.
2. SwiftData hanya jika data mulai butuh query, relasi, atau history kompleks.
3. CloudKit setelah MVP daily presence loop terbukti berguna.

Jangan menambahkan backend sebelum UI flow dan value loop terasa benar.

## 14. Accessibility Rules

Setiap interactive control harus:

- Punya label yang jelas.
- Tap target nyaman.
- Tidak menyampaikan makna hanya lewat warna.
- Tetap readable dengan Dynamic Type.

Mood chip harus selalu menampilkan text label, bukan hanya icon atau warna.

## 15. Preview Rules

Setiap view/screen SwiftUI harus memiliki preview.

Gunakan format SwiftUI terbaru:

- Pakai `#Preview { ... }`.
- Jangan pakai `PreviewProvider`.
- Jangan bungkus preview dengan `#if DEBUG`.
- Jangan membuat helper preview yang tidak perlu jika `AppState(...)` lokal sudah cukup jelas.

Wajib preview untuk:

- Screen di `Views/`, misalnya `HomeView`, `DailyCheckInView`, `UsView`, dan onboarding screens.
- Reusable component di `DesignSystem/Components/`, misalnya `PrimaryButton`, `MoodChip`, `PartnerStatusCard`, dan `CountdownCard`.
- App shell jika memungkinkan, misalnya `MainTabView`.

Preview harus:

- Menggunakan mock data atau `AppState` lokal.
- Tidak bergantung pada backend, CloudKit, network, notification permission, atau simulator-only side effect.
- Menampilkan state utama screen.
- Menambahkan state kosong atau edge case jika screen punya empty state penting.
- Tetap ringan dan mudah dibaca.

Contoh:

```swift
#Preview {
    NavigationStack {
        HomeView()
            .environmentObject(AppState(hasCompletedOnboarding: true))
    }
}
```

Untuk component:

```swift
#Preview {
    CountdownCard(meetAgainDate: Calendar.current.date(byAdding: .day, value: 24, to: .now))
        .padding()
}
```

Jika `#Preview` macro bermasalah saat build CLI di environment tertentu, jangan menghapus aturan preview dari codebase. Gunakan salah satu pendekatan berikut:

- Jalankan preview dari Xcode untuk visual QA.
- Sementara validasi CLI tetap memakai `xcodebuild`; jika macro plugin gagal karena sandbox, rerun build dengan izin di luar sandbox.
- Jika perlu, tulis preview dengan bentuk yang paling sederhana dan tanpa side effect.

Preview adalah bagian dari kualitas UI, bukan dekorasi.

## 16. Build and Verification Rules

Setelah perubahan Swift signifikan, jalankan:

```bash
/usr/bin/env DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer xcodebuild -project dekat.xcodeproj -scheme dekat -destination 'generic/platform=iOS' -derivedDataPath /tmp/dekat-derived CODE_SIGNING_ALLOWED=NO build
```

Sebelum menutup task, jalankan:

```bash
git diff --check
git status --short
```

Build warning dari CoreSimulatorService boleh dicatat jika generic iOS build tetap sukses. Compiler warning dari kode kita sendiri harus dibereskan jika mudah dan relevan.

## 17. Commit Rules

Gunakan commit kecil sesuai milestone.

Format message:

- `feat: add daily check in flow`
- `fix: improve countdown empty state`
- `polish: refine home cards`
- `chore: add codebase rules`

Jangan mencampur refactor besar, fitur baru, dan polish visual dalam satu commit kecuali task-nya memang kecil.

## 18. Adding a New Feature

Sebelum menambah fitur, jawab:

1. Fitur ini mendukung MVP loop atau post-MVP?
2. Screen mana yang memilikinya?
3. State-nya lokal atau shared?
4. Butuh model baru atau bisa pakai model yang ada?
5. Bisa dibangun tanpa backend?
6. Bagaimana cara build dan manual QA-nya?

Jika jawabannya belum jelas, update plan atau product brief dulu sebelum coding.

## 19. Red Flags

Hentikan dan rapikan jika muncul tanda berikut:

- `HomeView` atau `DailyCheckInView` terlalu panjang dan sulit discan.
- Banyak hardcoded spacing/color berulang.
- View langsung mengandung persistence atau sync logic.
- String enum ditulis ulang di banyak view.
- Fitur baru membutuhkan tab baru sebelum MVP stabil.
- App mulai terasa seperti tugas hubungan, bukan bantuan ringan.
- View atau reusable component baru tidak punya preview.

## 20. Current Technical Decision

Untuk saat ini, shared app state memakai:

```swift
final class AppState: ObservableObject
```

Alasannya: build CLI di environment ini lebih stabil dengan `ObservableObject` dibanding macro Observation. Keputusan ini boleh ditinjau ulang nanti jika project sudah stabil di Xcode dan macro build tidak bermasalah.

## 21. Principle

Dekat harus terasa ringan di produk dan ringan di codebase.

Kalau sebuah abstraction tidak membuat code lebih jelas, jangan tambahkan. Kalau sebuah fitur tidak membuat pasangan LDR lebih paham dan lebih tenang, jangan build dulu.
