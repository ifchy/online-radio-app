---
phase: 01
slug: playback-engine-walking-skeleton
status: verified
# threats_open = count of OPEN threats at or above workflow.security_block_on severity (the blocking gate)
threats_open: 0
asvs_level: 1
block_on: high
register_authored_at_plan_time: true
created: 2026-12-14
audited_head: 7eb11d5
---

# Phase 01 — Security

> Per-phase security contract: threat register, accepted risks, and audit trail.
> Threat register taken from the `<threat_model>` blocks of plans 01-01 … 01-16. Each mitigation was checked against the code at HEAD 7eb11d5 by gsd-security-auditor (ASVS L1). The audit ran the security-relevant suites: 590 tests passed.

---

## Trust Boundaries

| Boundary | Description | Data Crossing |
|----------|-------------|---------------|
| App ↔ station stream servers | ExoPlayer and the Dart resolver fetch official station streams and playlists over http/https | Public audio, playlist text and ICY metadata (untrusted input) |
| ICY metadata → UI / MediaSession | Now-playing text from the stream is shown in the app, the notification, the lock screen and the car | Untrusted text: sanitised, clamped, junk-filtered |
| App ↔ Android system (MediaSession, exported service/receiver, audio focus) | Media buttons, browse clients, audio focus and the foreground service | Play/pause/stop/skip commands and last-station metadata |
| Repo/CI ↔ GitHub Actions secrets | The release workflow signs with the upload key from repository secrets | Signing keystore and passwords (critical) |
| Device storage | shared_preferences | One first-launch timestamp; no personal data |

---

## Threat Register

| Threat ID | Category | Component | Severity | Disposition | Mitigation | Status |
|-----------|----------|-----------|----------|-------------|------------|--------|
| T-01-01 | Tampering | network_security_config.xml (cleartext media) | medium | accept | Official http:// streams; app-owned traffic is HTTPS-only (see AR-01) | closed |
| T-01-02 | Elevation of Privilege | exported AudioService / MediaButtonReceiver | low | accept | Required by MediaSession; transport controls (AR-02) and the last-played station name to browse clients (AR-16) | closed |
| T-01-03 | Information Disclosure | user_agent.dart | low | mitigate | UA carries only name, version and repo URL; exact-string test (user_agent.dart:3-4, http_clients_test.dart) | closed |
| T-01-04 | DoS (battery) | media_session_mapping.dart / AudioServiceConfig | high | mitigate | Paused/Error/Idle map to playing false; Idle maps to processingState idle; androidStopForegroundOnPause (media_session_mapping.dart:22-31, bootstrap.dart:92) | closed |
| T-01-SC | Tampering | pub dependencies | high | mitigate | Audited packages at caret versions; pubspec.lock committed (pubspec.yaml:30-66) | closed |
| T-02-01 | Information Disclosure | keystore / key.properties | critical | mitigate | .gitignore:112-117; no secret file tracked or ever added to history | closed |
| T-02-02 | Information Disclosure | release.yml logs | high | mitigate | Secrets via env/printf, -storepass:env, no echo, no set -x (release.yml:38-84) | closed |
| T-02-03 | Elevation of Privilege | ci.yml on fork PRs | high | mitigate | contents: read, no secrets in ci.yml, no pull_request_target/workflow_run | closed |
| T-02-04 | Tampering | debug-signed release artifacts | high | mitigate | Secrets guard; apksigner/keytool reject CN=Android Debug and require matching certs (release.yml:37-54,107-146) | closed |
| T-02-05 | Information Disclosure | keystore left on runner | medium | mitigate | $RUNNER_TEMP with umask 077; `if: always()` cleanup (release.yml:70-71,195-197) | closed |
| T-02-06 | Tampering | third-party GitHub Actions | medium | mitigate | Pinned tags; least-privilege token. SHA pinning planned for Phase 4 | closed |
| T-02-07 | Information Disclosure (privacy) | pubspec.lock | medium | mitigate | CI deny-list for tracking/analytics SDKs (ci.yml:73-78) | closed |
| T-02-08 | Information Disclosure | debug stations in release | medium | mitigate | strings check on libapp.so with a positive control (ci.yml:174-190, release.yml:163-179) | closed |
| T-03-01 | DoS (accessibility) | mini_player.dart | medium | mitigate | maxLines 1 with ellipsis, 48 dp buttons with tooltips; a11y guidelines and 2x text-scale tests | closed |
| T-03-02 | Tampering | ARB / generated l10n | low | accept | Compile-time assets reviewed via PRs; stale-codegen CI gate (AR-03) | closed |
| T-03-03 | Information Disclosure | locale resolution | low | accept | Reads device locale only; nothing stored or sent (AR-04) | closed |
| T-04-01 | DoS | HttpStreamResolver | high | mitigate | 5 s timeout, 64 KB cap with cancel, audio/* body never read (stream_resolver.dart:49-50,125,258-285,363-368) | closed |
| T-04-02 | Tampering / EoP | resolver output to ExoPlayer | high | mitigate | http/https allow-list on input, candidates, redirects and in MediaHttpClient (stream_resolver.dart:76,179,240,316; media_http_client.dart:24-30) | closed |
| T-04-03 | Tampering (MITM downgrade) | AppHttpClient | high | mitigate | HTTPS only, manual redirects, downgrade rejected (app_http_client.dart:30-80). Not yet used in Phase 1; Phase 2 traffic must use it | closed |
| T-04-04 | DoS | redirect loops / nesting | medium | mitigate | 5 redirects, depth 3, 10 candidates, fetch budget (stream_resolver.dart:51-53) | closed |
| T-04-05 | Information Disclosure | request headers | low | mitigate | UA only; set natively, no localhost proxy (just_audio_stream_player.dart:20-21) | closed |
| T-04-06 | Spoofing (SSRF-like) | playlist entries to loopback / LAN | low | accept | Curated stations only in Phase 1 (AR-05). **Revisit in Phase 2** with Radio Browser URLs | closed |
| T-05-01 | Tampering / Spoofing (content rights) | phase1_stations.dart | medium | mitigate | Source/verifiedAt per stream; owner confirmed official streams (UAT 82a) | closed |
| T-05-02 | Information Disclosure | debug_stations.dart in release | medium | mitigate | `!kReleaseMode` default, release-list test, import-locality gate, CI strings check | closed |
| T-05-03 | Tampering (MITM) | http:// stations | low | accept | Official endpoints, https listed first where offered; audio only (AR-06) | closed |
| T-06-01 | Spoofing / Tampering | ICY text (bidi, control chars) | medium | mitigate | sanitizeIcyText strips C0/C1 and bidi controls; parser always sanitises (sanitize.dart:36-40) | closed |
| T-06-02 | DoS | huge titles | medium | mitigate | 200-code-point clamp, no lone surrogate (sanitize.dart:27-29) | closed |
| T-06-03 | Tampering | cp1251 table | low | mitigate | Matches Python's codec 128/128; golden tests | closed |
| T-07-01 | DoS (battery) | media_session_mapping.dart | high | mitigate | All 8 status rows unit-tested; handler per-state test | closed |
| T-07-02 | Information Disclosure | first_launch_at | low | accept | One local timestamp, never transmitted (AR-07) | closed |
| T-07-03 | DoS (notification spam) | MediaItem republishing | low | mitigate | Republish only on change (radio_audio_handler.dart:689) | closed |
| T-08-01 | Spoofing / Tampering | ICY → MediaItem | medium | mitigate | Only parseIcyTitle output reaches `_setNowPlaying` (radio_audio_handler.dart:645-647) | closed |
| T-08-02 | DoS | rapid metadata updates | medium | mitigate | Distinct-value gate (radio_audio_handler.dart:661) | closed |
| T-08-03 | Integrity | stale title from previous station | low | mitigate | Generation guard, clear on switch/pause/stop/error, stop-before-load | closed |
| T-09-01 | Tampering (unwanted playback) | stale async results | medium | mitigate | Generation guard on every async event; CancelAllTimers on pause/stop; resting states start nothing. Holds after quick 261213-tmi | closed |
| T-09-02 | DoS (battery/data) | dead-stream rotation | high | mitigate | Max 2 dead-on-arrival rounds then full release (state_machine.dart:22,1274-1282,1646-1663) | closed |
| T-09-03 | Information Disclosure (privacy) | diagnostics log | low | mitigate | 50-entry in-memory buffer, no persistence or network sink (see AR-15) | closed |
| T-09-04 | Tampering | skip commands from other apps | low | accept | Moves within the user's curated list only (AR-08) | closed |
| T-10-01 | DoS (battery/data) | reconnect loop | high | mitigate | 3 min online budget, backoff capped at 30 s with jitter, full release on exhaustion | closed |
| T-10-02 | DoS (OS kill) | FGS during reconnect | high | mitigate | Connecting/Reconnecting report playing true (media_session_mapping.dart:24-28) | closed |
| T-10-03 | Tampering (unwanted playback) | pending timers after pause/stop | medium | mitigate | Same guards as T-09-01 | closed |
| T-11-01 | Information Disclosure | DebugPanel in release | medium | mitigate | `showDebugTools = !kReleaseMode`; widget test; import-locality gate | closed |
| T-11-02 | Information Disclosure (privacy) | diagnostics in DebugPanel | low | mitigate | Render only; no export, file or network I/O | closed |
| T-11-03 | Tampering | debug stream switcher | low | accept | Curated URLs, debug/profile builds only (AR-09) | closed |
| T-12-01 | DoS (battery/data) | retries while offline | high | mitigate | No backoff offline; 10 min offline budget; full release | closed |
| T-12-02 | DoS | connectivity event storms | low | mitigate | 500 ms debounce; idempotent triggers | closed |
| T-12-03 | Tampering (unwanted playback) | connectivity after pause/stop | medium | mitigate | Only Reconnecting/Buffering/Playing react (state_machine.dart:1439-1472) | closed |
| T-13-01 | DoS (battery) | Wi-Fi lock | high | mitigate | Lock derived from state; non-reference-counted (radio_audio_handler.dart:444-447, MainActivity.kt:38) | closed |
| T-13-02 | Tampering (unwanted audio) | resume after noisy / permanent loss | medium | mitigate | Only Interrupted + gain resumes; noisy and permanent loss pause | closed |
| T-13-03 | DoS (FGS start refused) | resume after a call | medium | mitigate | Interrupted reports playing true. Bluetooth hardware check deferred (UAT 8) | closed |
| T-13-04 | Elevation of Privilege | wifi_lock MethodChannel | low | accept | In-process only; own lock only (AR-10) | closed |
| T-14-01 | Tampering (unrequested audio) | gainAfterPause arm | medium | mitigate | Only SetVolume(1.0), only while ducked outside Interrupted | closed |
| T-14-02 | DoS (stuck duck) | duck across reloads (CR-01) | medium | mitigate | minSdk 26 (build.gradle.kts:38) plus reducer row | closed |
| T-14-03 | Tampering (weakened CI gate) | badging assertions | medium | mitigate | Exact-line minSdk '26' checks in both workflows | closed |
| T-14-04 | Information Disclosure | release.yml edits near signing | high | mitigate | Commit 43007f7 touched no secret lines; signing steps intact | closed |
| T-14-05 | DoS (install base) | minSdk raise | low | accept | Owner decision 2026-11-29 (AR-11) | closed |
| T-15-01 | Spoofing | `_pendingIcy` hold and replay | medium | mitigate | Generation check before hold; discard on generation change; replay through `_onIcyTitle` | closed |
| T-15-02 | Tampering | MediaItem.artist | medium | mitigate | Only parseIcyTitle output reaches `_setNowPlaying` | closed |
| T-15-03 | DoS | pre-ready hold | low | mitigate | Single slot, replayed once | closed |
| T-15-04 | Information Disclosure | held ICY text | low | accept | Memory only, never logged or persisted (AR-12) | closed |
| T-16-01 | Tampering (audio over a call) | `_start` / focus rows | high | mitigate | A start without focus emits only cleanup + RequestFocus; Resolve only after FocusGranted; a pick while Interrupted switches without loading (quick 261213-tmi) | closed |
| T-16-02 | Elevation (stored refused request) | RequestFocus execution | high | mitigate | Refusal released inside the command (radio_audio_handler.dart:488-500). The plan clause about a user start from Interrupted no longer applies: since quick 261213-tmi that path makes no request at all | closed |
| T-16-03 | DoS (stuck Connecting) | RequestFocus arm | medium | mitigate | A throw is handled as a refusal; FocusDenied queued before release. Test-fidelity caveat IN-15 (fakes.dart) | closed |
| T-16-04 | Spoofing (late grant) | focus generation guard | medium | mitigate | `_awaitsFocus`: current generation, Connecting, !focusHeld (state_machine.dart:1007-1010) | closed |
| T-16-05 | DoS (Android 15 FGS window) | publish vs RequestFocus order | medium | mitigate | Publish before commands (radio_audio_handler.dart:370-377). Bluetooth hardware check deferred (UAT 8) | closed |
| T-16-06 | Spoofing (IN-11) | fallback rows | low | mitigate | ClearNowPlaying in both Connecting→Connecting rows | closed |
| T-16-07 | Repudiation / Information Disclosure | focus diagnostics entries | low | accept | Memory only (AR-13) | closed |
| T-16-08 | DoS | activate() never answering | low | accept | audio_session answers synchronously (AR-14) | closed |

*Status: open · closed · open — below high threshold (non-blocking)*
*Severity: critical > high > medium > low — only open threats at or above workflow.security_block_on count toward threats_open*
*Disposition: mitigate (implementation required) · accept (documented risk) · transfer (third-party)*

---

## Accepted Risks Log

| Risk ID | Threat Ref | Rationale | Accepted By | Date |
|---------|------------|-----------|-------------|------|
| AR-01 | T-01-01 | Stations publish official streams over http://; media is unauthenticated audio; app-owned traffic goes through the HTTPS-only AppHttpClient | Plan 01-01 (owner-approved plan) | 2026-09 |
| AR-02 | T-01-02 | audio_service/MediaSession require the exports; they expose only transport controls that any Bluetooth device can send | Plan 01-01 | 2026-09 |
| AR-03 | T-03-02 | ARB files are compile-time assets reviewed through PRs; CI fails on stale generated l10n | Plan 01-03 | 2026-09 |
| AR-04 | T-03-03 | Locale resolution reads only the device locale and stores/sends nothing | Plan 01-03 | 2026-09 |
| AR-05 | T-04-06 | Phase 1 plays only owner-verified curated stations, so no untrusted playlist reaches the resolver. Must be revisited in Phase 2 (block loopback/private ranges) | Plan 01-04 | 2026-09 |
| AR-06 | T-05-03 | Official http endpoints; https listed first where offered; audio content only | Plan 01-05 | 2026-09 |
| AR-07 | T-07-02 | Only a local first-launch timestamp; no personal data; never transmitted | Plan 01-07 | 2026-10 |
| AR-08 | T-09-04 | Skip moves only within the curated list the user started from | Plan 01-09 | 2026-10 |
| AR-09 | T-11-03 | Stream switcher plays only curated URLs, in debug/profile builds only | Plan 01-11 | 2026-10 |
| AR-10 | T-13-04 | wifi_lock MethodChannel is in-process and controls only the app's own lock | Plan 01-13 | 2026-11 |
| AR-11 | T-14-05 | minSdk raised to 26; Android 7 is a small share and the app is not yet published | Owner (ifchy) | 2026-11-29 |
| AR-12 | T-15-04 | Held ICY text is public broadcast metadata kept in memory only and cleared on every generation change | Plan 01-15 | 2026-12 |
| AR-13 | T-16-07 | Focus diagnostics entries are in memory only, never persisted or sent | Plan 01-16 | 2026-12-13 |
| AR-14 | T-16-08 | audio_session answers requestAudioFocus synchronously, so no timeout is needed | Plan 01-16 | 2026-12-13 |
| AR-15 | T-09-03 / T-11-02 | The 50-entry in-memory diagnostics log stays in release builds; never persisted or sent | Owner (ifchy), UAT test 82b | 2026-12-14 |
| AR-16 | T-01-02 / UF-01 | The exported MediaBrowserService answers `recentRootId` with the last-played station (name and media ID) to any connecting browse client. Only a public station name is disclosed, and only to apps already installed on the device. The same name is already visible in the media notification and lock screen, and to any app with notification-listener access. Restricting callers to an allow-list would break "resume last station" from Bluetooth headsets, car head units and third-party media browsers | Owner (ifchy) | 2026-12-15 |

*Accepted risks do not resurface in future audit runs.*

---

## Unregistered Flags

| Flag | Source | Severity | Status |
|------|--------|----------|--------|
| UF-01: the exported MediaBrowserService answers `recentRootId` with the last-played station (name and media ID) to any connecting browse client (radio_audio_handler.dart:290-299, AndroidManifest.xml:39-47; review IN-05). This contradicts T-01-02's "no data is exposed" | 01-01-SUMMARY Threat Flags | low (Information Disclosure) | **Accepted** by the owner on 2026-12-15 as AR-16 |

---

## Carried-Forward Observations (non-blocking)

- T-02-06: Actions are pinned by tag, not SHA. SHA pinning is planned for Phase 4.
- T-04-03: AppHttpClient is unused in Phase 1. Phase 2 catalogue and Radio Browser traffic must go through it.
- T-16-03 / IN-15: `FakeAudioSessionPort` throws before caching the request, so one assertion cannot fail. The fix belongs in test/support/fakes.dart.
- IN-16: a millisecond window after AUDIOFOCUS_LOSS that ends Paused. Keep the rule "permanentLoss always pauses".
- WR-02: Interrupted has no upper time limit (the FGS and wake lock are held until the gain).
- T-01-SC: dev dependency `shared_preferences_platform_interface` 2.4.2 is not in the RESEARCH audit table. It is published by flutter.dev and already a transitive dependency.

---

## Security Audit Trail

| Audit Date | Threats Total | Closed | Open | Run By |
|------------|---------------|--------|------|--------|
| 2026-12-14 | 68 | 68 | 0 | gsd-security-auditor (ASVS L1, block_on high), HEAD 7eb11d5 |

---

## Sign-Off

- [x] All threats have a disposition (mitigate / accept / transfer)
- [x] Accepted risks documented in Accepted Risks Log
- [x] `threats_open: 0` confirmed
- [x] `status: verified` set in frontmatter

**Approval:** verified 2026-12-14; UF-01 accepted by the owner as AR-16 on 2026-12-15
