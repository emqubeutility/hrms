# UI / UX Guide

The rules for building screens in this app. It is a **living document**: update it in the same change that adds or alters a UI pattern, and add a line to the change log at the end.

- Design references (Mauve palette): `ui-mockups/hrms-dashboard-v10-colors.html` (dashboard), `ui-mockups/hrms-my-profile-v2.html` (My profile).
- Vocabulary (what a drawer, pill or empty state is): `planning/UI_UX_GLOSSARY.md`.
- Working code: `frontend/styles/theme.css`, `frontend/components/Layout.tsx`, `frontend/components/dashboard/`, `frontend/pages/my-profile.tsx` with `frontend/styles/my-profile.css`.

## 1. Principles

1. **Calm, not colourful.** One brand colour. Gradient only on the logo, the active menu item, the first figure card and hovered quick actions.
2. **Real data only.** Never show invented figures. A module that is not built says "Coming soon". Sample data belongs in the local database, never in page code.
3. **Show each fact once** on a screen. (Anniversaries once appeared in two cards.)
4. **Respect permissions.** The API decides what a person may see; do not draw what it does not send.
5. **Keep it short.** Do not add boxes that have nothing to do (the "Need help?" box was removed).

## 2. Colour

Colours come from **System settings → Branding**. Never hard-code a brand colour.

| Use | Inside `.ph` | Tailwind |
| --- | --- | --- |
| Brand / primary | `var(--p)` | `blue-600` (mapped to the brand) |
| Brand dark | `var(--p2)` | `blue-800` |
| Lighter shades | `var(--s1)` `var(--s2)` `var(--s3)` | |
| Soft tints (hover, selected) | `var(--t1)` `var(--t2)` | `blue-50` |
| Text / secondary text | `var(--text)` `var(--muted)` | |
| Borders / page background | `var(--line)` `var(--bg)` | |

Meaning colours are fixed whatever the brand: green `#0f9d76` good, amber `#c27c0e` waiting or late, rose `#c2416c` needs attention, red for destructive actions. Always pair colour with words.

Presets live in `frontend/components/settings/BrandingPanel.tsx` (`PALETTES`).

## 3. Shape, spacing, type

- Radius: cards 20px, buttons and menu rows 13px, small controls 8–10px, pills fully round.
- Gap between cards: 18px. Card padding: 20px.
- Type: page title 21px bold, card title 16px bold, body 14px, secondary 12–13px, big figures 34px.
- Gaps between items in a list must be equal.

## 4. Page layout

- Every signed-in page sits inside `Layout`; do not build another sidebar or header.
- `ph-stats` (figure cards), `ph-row` (2:1), `ph-three` (three columns). They collapse on narrow screens.
- No sideways page scrolling at 375px. Wide tables scroll inside their card.
- Top bar: stays in view; once the page is scrolled it is shorter with a frosted, see-through background (`.ph-top`). Overlays must sit above z-30. There is no employee search in it (removed on request).

## 5. Components: reuse before building

| Need | Use |
| --- | --- |
| Boxed section | `Card` (`dashboard/ui.tsx`) |
| Count or label chip | `Pill` / `ph-pill` |
| Loading, empty, failed | `Skeleton`, `Empty`, `Failed` |
| Person circle | `Avatar` |
| Clickable count row | `ph-line` |
| Person or date row | `ph-who` |
| Progress | `ph-meter` |
| Tab switch | `ph-tabs` with `aria-pressed` |
| Short task or confirmation | `components/Modal.tsx` |
| Long form beside a list | `components/Drawer.tsx` |
| Attendance or leave status | `components/StatusBadge.tsx` |
| Dropdown, date, paging | `Select`, `DateInput`, `Pagination` |

Success and error toasts come automatically from `lib/api.ts` for changes; do not add a second message.

### Detail pages (pattern from My profile)

- Order: hero with the person, four figure cards, then the main details beside a narrow side card.
- Group many fields into tabs; give each tab one visual form (ID card, contact cards, family tree, bank card) rather than a plain label list.
- Rich but not busy: avoid an icon on every field, and keep repeated items compact (one row per family member). Do not repeat labels that say nothing, such as "No contact on file".
- A card with no data stays in place and says so, so the layout does not jump between people.
- Account and ID numbers are always masked.
- Page styles that are too large for utilities go in their own stylesheet, scoped under one class, using the `.ph` colour tokens.

### Form fields (ready, not applied yet)

- Design: `ui-mockups/hrms-fields-modals-v1.html` (fields, tabs, accordion, modals). The user chose this version over v2 and v3.
- Component: `components/Field.tsx` with `TextField`, `TextAreaField`, `SelectField`, `DateField`. The label rests in an empty field and floats onto the border when focused or filled.
- Dates use the `@pglejzer/datepicker-ui` library through `DateInput` (`DateField` wraps it; theme overrides in `styles/date-picker.css`). Do not add native date inputs or another date library.
- To do later: use these on real forms (check the date picker and dropdown there first); build multi-select, radio, switch, upload, tabs and accordion components.
- Floating label adapted from Uiverse.io (alexruix, MIT); keep the credit comment.

## 6. Sidebar

- The menu comes from Menus & Rights. Do not hard-code pages or roles.
- One group open at a time; submenus slide open (`ph-sub`).
- Current page: gradient row, or a dot and tint in a submenu. A group holding the current page has a filled icon.
- Waiting counts sit on the icon so they never cut off the label.
- Rows do not move on hover. Icon boxes must stay visible on tinted rows.
- No visible scrollbar; the menu still scrolls when it has to.
- User name and logout stay at the bottom.

## 7. Behaviour and motion

- Every screen handles loading, empty, error and success.
- Approve, reject and delete ask for confirmation first.
- Motion is short (0.2–0.4s, `var(--ease)`) and is switched off for `prefers-reduced-motion`.
- Cards lift on hover. Menu rows only change colour.

## 8. Accessibility

- Use real buttons and links; icon-only buttons need `aria-label`.
- Visible keyboard focus; hidden content must not be reachable by Tab.
- Names wrap rather than being cut off where there is room.

## 9. Before calling a screen done

- [ ] Checked as each role that can open it
- [ ] Checked at desktop (1440×900) and phone (375px)
- [ ] Loading, empty and error states seen
- [ ] Long names and zero values look right
- [ ] Tried with a second brand palette
- [ ] `npx tsc --noEmit` passes in `frontend/`
- [ ] This guide updated if a pattern changed

## 10. Known gaps

- Only the dashboard, My profile, sidebar and header use the v10 style. Other pages still use the earlier Tailwind styling.
- No dark mode.
- My profile highlights (career, awards, kudos, goals, training, assets) have no entry screen yet.
- Manager and HR Admin views of the new dashboard have not been checked.

## Change log

| Date | Change |
| --- | --- |
| 2026-12-09 | First version: v10 dashboard, sidebar and header, animated submenus. |
| 2026-12-09 | My profile matches the v2 mockup. Its styles are in styles/my-profile.css, scoped under .mp, using the .ph tokens. |
| 2026-12-09 | Top bar is sticky; once scrolled it is shorter with a frosted, see-through background (.ph-top). Overlays must sit above z-30. |
| 2026-12-09 | Added the detail-page pattern from My profile; recorded the top bar behaviour and removal of employee search. |
| 2026-12-09 | Employee list rebuilt (listing pattern: one panel with toolbar, table and pager; every field sortable with empty values last; action column pinned right with a single divider, no shadow; cards below 860px). Styles in styles/employees.css, scoped under .el. |
| 2026-12-09 | Added floating-label field components (components/Field.tsx), not yet used on any page. |
| 2026-12-09 | Every dashboard figure card for HR and managers shows a smooth wave from real data; unchanged data is a level band. Pending Approvals history covers leave and corrections only. |
