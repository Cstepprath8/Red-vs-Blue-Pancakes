# Challenge brief: MundiVeo interface

*English summary of "Opdracht: Mundiveo platform" (Gilde Opleidingen). Authoritative
source: the PDF in the project. Client: Johan de Klijn. Level 6, 10 weeks.*

## Background and problem
MundiVeo is an open-source, European alternative to YouTube (privacy and transparency
first). The design and technology exist, but the interface does not; you build it. On big
platforms, viewers do not know why a video is recommended or what data is kept, creators
do not know how visibility and income decisions are made, and advertisers cannot predict
campaign cost. MundiVeo makes this transparent; AVG/GDPR first.

## Goal
A working user interface. The mock-up on mundiveo.com is inspiration; it shows all roles
on one page with a role picker for the demo. In the real product the login decides which
screens a user sees.

## Technical requirements (summary)
1. React + TypeScript, Tailwind CSS, Video.js, built with Vite. 2. Read the full technical
design / ERD in the MundiVeo repo. 3. A Dockerfile builds the app and serves it as static
files; handed to the infrastructure team. 4. API via the relative path `/api`; no
per-environment settings baked in. 5. One API layer so a mock API can be swapped for the
real one. 6. Only MundiVeo's own login endpoints; no external auth SDK. 7. No external
services for visitors (no CDNs, external fonts, analytics or trackers). 8. Accessibility:
WCAG 2.2 AA. 9. Multilingual: all text in translation files, none hard-coded. 10. Quality:
TypeScript strict, ESLint, Prettier, tests. 11. Security: OWASP Top 10; user content never
raw HTML; no secrets; `npm audit`. 12. Licences: AGPL-3.0; every dependency checked. 13.
GitHub only; PRs reviewed; nothing to Codeberg. 14. TSDoc and an interface README.

## Requirements (F1 to F18, source: challenge brief)
| Nr | Requirement | Prio |
|---|---|---|
| F1 | Top bar: logo, search, settings for language/theme/text size | Must |
| F2 | Responsive (mobile/tablet/desktop) | Must |
| F3 | Dark and light theme, remembered | Must |
| F4 | User-adjustable text size | Must |
| F5 | Multilingual: EN and NL (Must); DE/FR/ES (Could) | Must/Could |
| F6 | Screens and actions depend on the logged-in role | Must |
| F7 | Homepage with trending; watch without login; message on like/save | Must |
| F8 | Search on title, tags, description | Must |
| F9 | Register and log in; state which data is stored and why | Must |
| F10 | Watch page: player (quality), title, views, like, comment, share, report, follow | Must |
| F11 | Post and show comments | Must |
| F12 | "Up next" with the reason per recommendation | Must |
| F13 | Creator upload with progress and status, title, description, thumbnail, ad slots, tags | Must |
| F14 | Studio dashboard: key figures, views chart, video list | Should |
| F15 | Monetisation settings (switches), Phase 2, non-functional | Should |
| F16 | Advertiser console prototype: campaigns, create, report; no real payments | Should |
| F17 | Moderator review queue with filters and approve/remove/escalate | Should |
| F18 | Admin overview: user management and platform settings | Could |

Resources: https://github.com/jdeklijn/mundiveo-platform · https://mundiveo.com · YouTube, Vimeo, Dailymotion (reference). Assessment: official SPL form.
