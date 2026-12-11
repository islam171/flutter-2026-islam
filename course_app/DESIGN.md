---
name: "Bllim Easy — Anime Academy Design System"
description: "Vibrant anime-inspired mobile learning design system pairing sky-blue brand energy with warm mustard-gold accents, soft pill-and-sticker surfaces, and clear Russian educational typography."
---

## Overview

**Bllim Easy** is a mobile-first educational platform for students preparing for ENT exams, mastering Mathematics, English, History, and Programming, wrapped in an inviting anime academy aesthetic. The interface feels energetic, friendly, and encouraging—never sterile or corporate. Expressive anime study companions, soft pill-shaped actions, and sticker-like progress badges turn daily study sessions into rewarding quests while keeping lesson structure crystal clear.

## Colors

The palette is anchored by the brand's vivid sky blue (`#1EA8F8`) from the Bllim Easy logo, paired with warm mustard gold (`#E2B540`) for XP streaks, achievements, and calls to action, and a muted rose-taupe tertiary (`#B59392`) for subtle editorial warmth.

- **Primary:** Deep sky blue (`#006397` in light mode, `#92CCFF` in dark mode) for interactive actions, active navigation, and primary buttons, paired with `primary-container` (`#1EA8F8`) for expressive hero banners and brand highlights.
- **Secondary:** Warm mustard gold (`#775A00` / `#FECE57` container) for streaks, XP badges, and course enrollment highlights.
- **Surfaces:** Cool, airy paper-white (`#F7F9FF`) in light mode and deep twilight slate (`#0F1419`) in dark mode—never pure `#000000`—creating a calm reading canvas behind vibrant anime illustrations.

```yaml
colors:
  brand-sky: "#1EA8F8"
  success: "#167E53"
  on-success: "#FFFFFF"
  light:
    primary: "#006397"
    on-primary: "#FFFFFF"
    primary-container: "#1EA8F8"
    on-primary-container: "#003A5B"
    secondary: "#775A00"
    on-secondary: "#FFFFFF"
    secondary-container: "#FECE57"
    on-secondary-container: "#735700"
    tertiary: "#745757"
    on-tertiary: "#FFFFFF"
    tertiary-container: "#BA9897"
    on-tertiary-container: "#493130"
    error: "#BA1A1A"
    on-error: "#FFFFFF"
    error-container: "#FFDAD6"
    on-error-container: "#93000A"
    background: "#F7F9FF"
    on-background: "#171C21"
    surface: "#F7F9FF"
    surface-dim: "#D6DAE1"
    surface-bright: "#F7F9FF"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#F0F4FB"
    surface-container: "#EAEEF5"
    surface-container-high: "#E4E8EF"
    surface-container-highest: "#DFE3EA"
    on-surface: "#171C21"
    surface-variant: "#DAE3EF"
    on-surface-variant: "#3F4851"
    outline: "#6F7882"
    outline-variant: "#BEC7D3"
    inverse-surface: "#2C3136"
    inverse-on-surface: "#EDF1F8"
    inverse-primary: "#92CCFF"
  dark:
    primary: "#92CCFF"
    on-primary: "#003351"
    primary-container: "#1EA8F8"
    on-primary-container: "#003A5B"
    secondary: "#EFC04B"
    on-secondary: "#3E2E00"
    secondary-container: "#B38B14"
    on-secondary-container: "#251A00"
    tertiary: "#E3BEBD"
    on-tertiary: "#422A2A"
    tertiary-container: "#BA9897"
    on-tertiary-container: "#493130"
    error: "#FFB4AB"
    on-error: "#690005"
    error-container: "#93000A"
    on-error-container: "#FFDAD6"
    background: "#0F1419"
    on-background: "#DFE3EA"
    surface: "#0F1419"
    surface-dim: "#0F1419"
    surface-bright: "#353A3F"
    surface-container-lowest: "#0A0F13"
    surface-container-low: "#171C21"
    surface-container: "#1B2025"
    surface-container-high: "#262A30"
    surface-container-highest: "#30353B"
    on-surface: "#DFE3EA"
    surface-variant: "#3F4851"
    on-surface-variant: "#BEC7D3"
    outline: "#88929C"
    outline-variant: "#3F4851"
    inverse-surface: "#DFE3EA"
    inverse-on-surface: "#2C3136"
    inverse-primary: "#006397"
```

## Typography

A friendly, high-legibility pairing built on a 1.2 modular scale: **Fuzzy Bubbles** brings playful anime-notebook personality to display titles and brand marks, **Rubik** delivers crisp Cyrillic legibility across all Russian body copy, headings, and controls, and **Source Code Pro** formats XP counters, ENT scores, lesson timers, and programming snippets.

```yaml
typography:
  display-lg:
    fontFamily: "Fuzzy Bubbles"
    fontSize: 40px
    fontWeight: 700
    lineHeight: 46px
    letterSpacing: -0.5px
  display-lg-mobile:
    fontFamily: "Fuzzy Bubbles"
    fontSize: 32px
    fontWeight: 700
    lineHeight: 38px
    letterSpacing: -0.25px
  headline-lg:
    fontFamily: "Rubik"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 34px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Rubik"
    fontSize: 22px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: 0px
  title-lg:
    fontFamily: "Rubik"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  title-md:
    fontFamily: "Rubik"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Rubik"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 24px
    letterSpacing: 0px
  body-md:
    fontFamily: "Rubik"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Rubik"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0.1px
  label-md:
    fontFamily: "Rubik"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0.2px
  label-sm:
    fontFamily: "Rubik"
    fontSize: 11px
    fontWeight: 500
    lineHeight: 14px
    letterSpacing: 0.3px
  mono-md:
    fontFamily: "Source Code Pro"
    fontSize: 13px
    fontWeight: 600
    lineHeight: 18px
    letterSpacing: 0px
```

## Layout & Spacing

A comfortable, airy mobile-first fluid grid (`390px` viewport) with `16px`–`20px` horizontal page margins and a strict `4px` base step. Cards and list items breathe with generous internal padding (`16px`–`20px`) and `12px`–`16px` vertical rhythm, avoiding cramped multi-column clutter. Bottom navigation docks cleanly at `z-30` with matching bottom scroll padding (`pb-24`) on main content.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 20px
  section: 24px
  page-margin: 20px
```

## Elevation & Depth

Hierarchy relies on **Tonal Layers** rather than heavy drop shadows or harsh outlines. Background surfaces (`surface`) step upward to `surface-container-lowest` (`#FFFFFF` in light mode) for primary course cards, and `surface-container-low` / `surface-container` for secondary groups, filter chips, and settings rows. Interactive sticky headers and bottom navigation use clean surface fills with a subtle `outline-variant` top or bottom hairline.

## Shapes

The **Pill & Sticker** shape language pairs full-pill buttons, chips, and badges (`9999px`) with soft `20px` (`rounded-lg`) course cards and `16px` (`rounded-md`) inner media thumbnails. Nested elements step down in radius by `4px`–`8px` relative to their parent container.

```yaml
rounded:
  sm: 8px
  DEFAULT: 12px
  md: 16px
  lg: 20px
  xl: 28px
  full: 9999px
```

## Motion & Micro-interaction

Motion is snappy and playful without ever delaying the learner. Button presses and chip toggles respond in `120ms`, while course cards and bottom sheets enter with a smooth decelerating curve (`250ms`). All animations respect `prefers-reduced-motion` and animate only `transform`, `opacity`, and color.

```yaml
motion:
  state-change:
    duration: 120ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 250ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

- **Tone of voice:** Warm, encouraging, and direct—like a supportive senpai or study buddy. Clear Russian copy in sentence case; avoid stiff academic bureaucracy or empty hype.
- **Terminology:** Consistently use «Курс», «Урок», «Записаться», «Прогресс», «ЕНТ» across all screens.
- **Action labels:** Verb-led and outcome-oriented («Продолжить урок», «Записаться на курс», «Сменить тему», «Войти в аккаунт»).
- **Numbers & progress:** Always use `tabular-nums` for percentages (`72%`), XP (`1 450 XP`), lesson counts (`12/20 уроков`), and ENT scores (`118/140`).

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Chip** → `@components/chip.html` — `chip-action`, `chip-input`, `chip-with-icon`
- **Input Field** → `@components/input-field.html` — `input-field-text`, `input-field-icon`
- **Tabs** → `@components/tabs.html` — `tabs-horizontal`, `tabs-with-icon`
